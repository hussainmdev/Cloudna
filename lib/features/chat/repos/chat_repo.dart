import 'dart:async';
import 'dart:convert';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/services/crypto_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/features/chat/enums/loading_more_mode.dart';
import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/encrypted_message_payload.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/models/message_payload.dart';
import 'package:cloudna/features/chat/repos/messages_cache_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'chat_repo.g.dart';

@Riverpod(keepAlive: true)
IChatRepo? chatRepo(Ref ref) {
  final spaceState = ref.watch(spaceStateProvider).value;
  final userId = ref.watch(authStateProvider).user?.id;
  final cryptoService = ref.watch(cryptoServiceProvider);
  final client = ref.watch(supabaseClientProvider);
  final cacheRepo = ref.watch(messagesCacheRepoProvider);
  if (spaceState == null || userId == null) return null;
  return ChatRepo(userId, spaceState, cryptoService, client, cacheRepo);
}

abstract class IChatRepo {
  Future<Result<void, Object>> sendMessage(Message message);

  void startListening();

  Future<Result<bool, Object>> fetchMessages({
    int limit = 20,
    LoadingMoreMode mode = LoadingMoreMode.older,
    DateTime? cursor,
  });

  Future<Result<Message, Object>> decryptMessage(
    EncryptedMessagePayload payload,
  );

  Future<Result<void, Object>> deleteMessage(String messageId);

  Future<Result<void, Object>> editMessage(Message message);
}

class ChatRepo implements IChatRepo {
  final SpaceState _spaceState;
  final String _userId;
  final ICryptoService _cryptoService;
  final SupabaseClient _client;
  final IMessagesCacheRepo _cacheRepo;
  RealtimeChannel? _channel;

  ChatRepo(
    this._userId,
    this._spaceState,
    this._cryptoService,
    this._client,
    this._cacheRepo,
  );

  EncryptedMessagePayload _mapRowToEncryptedMessagePayload(
    Map<String, dynamic> row,
  ) {
    final id = row['id'] as String?;
    final cipherText = row['ciphertext'] as String?;
    final timestamp = row['created_at'] as String?;
    final createdAT = DateTime.parse(timestamp ?? '');
    final lastEditedAt = DateTime.tryParse(
      row['last_edited_at'] as String? ?? '',
    );
    final attachmentId = row['attachment_id'] as String? ?? '';
    final repliedToId = row['replied_to_id'] as String?;
    if (id == null || cipherText == null || timestamp == null) {
      throw ArgumentError('Invalid message data');
    }
    return EncryptedMessagePayload(
      id: id,
      ciphertext: cipherText,
      createdAt: createdAT,
      lastEditedAt: lastEditedAt,
      attachmentId: attachmentId,
      repliedToId: repliedToId
    );
  }

  @override
  Future<Result<bool, Object>> fetchMessages({
    int limit = 20,
    LoadingMoreMode mode = LoadingMoreMode.older,
    DateTime? cursor,
  }) async {
    try {
      var query = _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId);
      if (cursor != null) {
        if (mode == LoadingMoreMode.newer) {
          query = query.gt('created_at', cursor);
        } else {
          query = query.lt('created_at', cursor);
        }
      }
      final rows = await query.order('created_at').limit(limit);
      if (rows.isEmpty) {
        return Success(false);
      }
      final messages = <Message>[];
      for (final row in rows) {
        try {
          final payload = _mapRowToEncryptedMessagePayload(row);
          final result = await decryptMessage(payload);
          if (result is Success<Message, Object>) {
            messages.add(result.data);
          }
        } catch (e, stackTrace) {
          AppLogger.error(
            'Failed to map message row',
            error: e,
            stackTrace: stackTrace,
          );
        }
      }
      _cacheRepo.cacheMessages(messages);
      return Success(true);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to fetch messages',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e);
    }
  }

  @override
  void startListening() {
    _channel?.unsubscribe();

    final spaceId = _spaceState.spaceId;
    _channel = _client.channel('public:messages:$spaceId');

    _channel!
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'messages',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'space_id',
            value: spaceId,
          ),
          callback: (PostgresChangePayload payload) async {
            try {
              switch (payload.eventType) {
                case PostgresChangeEvent.delete:
                  final id = payload.oldRecord['id'] as String?;
                  if (id != null) {
                    _cacheRepo.removeMessage(id);
                  }
                  break;

                // 2. INSERT & UPDATE
                case PostgresChangeEvent.insert:
                case PostgresChangeEvent.update:
                  final row = payload.newRecord;
                  final encryptedPayload = _mapRowToEncryptedMessagePayload(
                    row,
                  );
                  final result = await decryptMessage(encryptedPayload);

                  if (result is Success<Message, Object>) {
                    _cacheRepo.upsertMessage(result.data);
                  }
                  break;

                default:
                  break;
              }
            } catch (e, st) {
              AppLogger.error(
                'Failed to process postgres change',
                error: e,
                stackTrace: st,
              );
            }
          },
        )
        .subscribe((status, _) async {
          if (status == RealtimeSubscribeStatus.subscribed) {
            await syncMissingMessages();
          }
        });
  }

  Future<void> syncMissingMessages() async {
    final spaceId = _spaceState.spaceId;
    final lastSync = _cacheRepo.lastSyncTimestamp?.toIso8601String();

    // 1. Cold start: regular initial fetch
    if (lastSync == null) {
      await fetchMessages();
      return;
    }

    try {
      final results = await Future.wait([
        // New or updated full rows
        _client
            .from('messages')
            .select()
            .eq('space_id', spaceId)
            .or('created_at.gt.$lastSync,last_edited_at.gt.$lastSync')
            .order('created_at', ascending: true),

        // Only IDs
        _client.from('messages').select('id').eq('space_id', spaceId),
      ]);

      final deltaRows = results[0] as List<dynamic>;
      final activeIdRecords = results[1] as List<dynamic>;

      final decryptedMessages = <Message>[];
      for (final row in deltaRows) {
        final payload = _mapRowToEncryptedMessagePayload(
          row as Map<String, dynamic>,
        );
        final result = await decryptMessage(payload);
        if (result is Success<Message, Object>) {
          decryptedMessages.add(result.data);
        }
      }

      if (decryptedMessages.isNotEmpty) {
        _cacheRepo.cacheMessages(decryptedMessages);
      }

      final activeServerIds = activeIdRecords
          .map((record) => record['id'] as String)
          .toList();

      _cacheRepo.pruneDeleted(activeServerIds);
    } catch (e, st) {
      AppLogger.error(
        'Failed to sync missing messages',
        error: e,
        stackTrace: st,
      );
    }
  }

  Future<Message?> _getOrFetchMessage(String id) async {
    final cachedMessage = _cacheRepo.getMessage(id);
    if (cachedMessage != null) {
      return cachedMessage;
    }

    try {
      final rows = await _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId)
          .eq('id', id)
          .limit(1);

      if (rows.isEmpty) {
        return null;
      }

      final row = rows.first;
      final encryptedPayload = _mapRowToEncryptedMessagePayload(row);
      return await _decryptPayloadToMessage(encryptedPayload, getNested: false);
    } catch (e, st) {
      AppLogger.error(
        'Failed to fetch message by ID',
        error: e,
        stackTrace: st,
      );
    }
    return null;
  }

  @override
  Future<Result<void, Object>> deleteMessage(String messageId) async {
    try {
      await _client.from('messages').delete().eq('id', messageId);
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to delete message',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e);
    }
  }

  @override
  Future<Result<void, Object>> editMessage(Message message) async {
    final payload = _payloadFromMessage(message);
    try {
      final encryptedPayload = await _cryptoService.encryptBytes(
        bytes: utf8.encode(jsonEncode(payload.toJson())),
        secretKeyBytes: _spaceState.spaceKey,
      );
      final cipherText = base64UrlEncode(encryptedPayload);
      await _client
          .from('messages')
          .update({'ciphertext': cipherText})
          .eq('id', message.id);
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to edit message',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e);
    }
  }

  @override
  Future<Result<Message, Object>> decryptMessage(
    EncryptedMessagePayload payload,
  ) async {
    try {
      final message = await _decryptPayloadToMessage(payload);
      return Success(message);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to decrypt message',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e);
    }
  }

  Future<Message> _decryptPayloadToMessage(
    EncryptedMessagePayload payload, {
    bool getNested = true,
  }) async {
    Message? repliedTo;
    if (payload.repliedToId != null && getNested) {
      repliedTo = await _getOrFetchMessage(payload.repliedToId!);
    }
    final decryptedBytes = await _cryptoService.decryptBytes(
      bytes: base64Decode(payload.ciphertext),
      secretKeyBytes: _spaceState.spaceKey,
    );
    final jsonString = utf8.decode(decryptedBytes);
    final decryptedPayload = MessagePayload.fromJson(jsonDecode(jsonString));
    final message = Message(
      id: decryptedPayload.id,
      text: decryptedPayload.text,
      timestamp: decryptedPayload.clientTimestamp,
      isMine: decryptedPayload.senderId == _userId,
      lastEditedAt: decryptedPayload.lastEditedAt,
      attachment: decryptedPayload.attachment,
      status: MessageStatus.sent,
      repliedTo: repliedTo
    );
    return message;
  }

  MessagePayload _payloadFromMessage(Message message) {
    return MessagePayload(
      id: message.id,
      text: message.text,
      senderId: _userId,
      clientTimestamp: message.timestamp,
      lastEditedAt: message.lastEditedAt,
      attachment: message.attachment,
      repliedToId: message.repliedTo?.id,
    );
  }

  @override
  Future<Result<void, Object>> sendMessage(Message message) async {
    final payload = _payloadFromMessage(message);
    try {
      final encryptedPayload = await _cryptoService.encryptBytes(
        bytes: utf8.encode(jsonEncode(payload.toJson())),
        secretKeyBytes: _spaceState.spaceKey,
      );
      final cipherText = base64UrlEncode(encryptedPayload);
      await _client.from('messages').insert({
        'id': payload.id,
        'space_id': _spaceState.spaceId,
        'ciphertext': cipherText,
        'attachment_id': payload.attachment?.id,
        'replied_to_id': payload.repliedToId,
      });
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to send message',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e);
    }
  }
}
