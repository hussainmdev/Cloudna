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

/// One page of messages, newest first. [hasMore] is false at the end of history.
typedef MessagePage = ({List<Message> messages, bool hasMore});

/// Messages surrounding a target, newest first.
typedef MessageWindow = ({List<Message> messages, bool hasOlder, bool hasNewer});

abstract class IChatRepo {
  Future<Result<void, Object>> sendMessage(Message message);

  void startListening();

  /// Fetch the page next to [cursor] in [mode], or the latest page when
  /// [cursor] is null. Does not write to the cache.
  Future<Result<MessagePage, Object>> fetchPage({
    int limit = 20,
    LoadingMoreMode mode = LoadingMoreMode.older,
    DateTime? cursor,
  });

  /// Fetch a window around [messageId]. Does not write to the cache.
  Future<Result<MessageWindow, Object>> fetchAround(String messageId);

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

  /// Decrypt [rows], keeping their order and skipping unreadable ones.
  ///
  /// Quoted messages are resolved after the whole batch is decrypted, so a
  /// quote of a message in the same batch costs no extra request.
  Future<List<Message>> _decryptRows(List<Map<String, dynamic>> rows) async {
    final decrypted = <(Message, String?)>[];
    for (final row in rows) {
      try {
        final payload = _mapRowToEncryptedMessagePayload(row);
        final message = await _decryptPayloadToMessage(
          payload,
          getNested: false,
        );
        decrypted.add((message, payload.repliedToId));
      } catch (e, stackTrace) {
        AppLogger.error(
          'Failed to decrypt message row',
          error: e,
          stackTrace: stackTrace,
        );
      }
    }

    final batch = {for (final (message, _) in decrypted) message.id: message};
    final messages = <Message>[];
    for (final (message, repliedToId) in decrypted) {
      if (repliedToId == null) {
        messages.add(message);
        continue;
      }
      final repliedTo =
          batch[repliedToId] ?? await _getOrFetchMessage(repliedToId);
      messages.add(message.copyWith(repliedTo: repliedTo));
    }
    return messages;
  }

  @override
  Future<Result<MessagePage, Object>> fetchPage({
    int limit = 20,
    LoadingMoreMode mode = LoadingMoreMode.older,
    DateTime? cursor,
  }) async {
    try {
      // Newer pages must be read oldest-first, otherwise the limit would
      // return the latest messages instead of the ones next to the cursor.
      final ascending = cursor != null && mode == LoadingMoreMode.newer;
      var query = _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId);
      if (cursor != null) {
        final value = cursor.toUtc().toIso8601String();
        query = ascending
            ? query.gt('created_at', value)
            : query.lt('created_at', value);
      }
      final rows = await query
          .order('created_at', ascending: ascending)
          .limit(limit);
      final messages = await _decryptRows(rows);
      return Success((
        messages: ascending ? messages.reversed.toList() : messages,
        hasMore: rows.length == limit,
      ));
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
  Future<Result<MessageWindow, Object>> fetchAround(String messageId) async {
    const side = 10;
    try {
      // 1. Fetch the target message itself to get its timestamp
      final targetRows = await _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId)
          .eq('id', messageId)
          .limit(1);

      if (targetRows.isEmpty) {
        return Failure(Exception('Message not found: $messageId'));
      }

      final targetRow = targetRows.first;
      final targetTimestamp = targetRow['created_at'] as String;

      // 2. Fetch the neighbours on both sides
      final olderRows = await _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId)
          .lt('created_at', targetTimestamp)
          .order('created_at', ascending: false)
          .limit(side);

      final newerRows = await _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId)
          .gt('created_at', targetTimestamp)
          .order('created_at', ascending: true)
          .limit(side);

      // 3. Combine newest-first and decrypt
      final messages = await _decryptRows([
        ...newerRows.reversed,
        targetRow,
        ...olderRows,
      ]);

      return Success((
        messages: messages,
        hasOlder: olderRows.length == side,
        hasNewer: newerRows.length == side,
      ));
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to fetch around message $messageId',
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
                    // An edit to a message that isn't loaded must not be
                    // added, or it would leave a hole in the history.
                    if (payload.eventType == PostgresChangeEvent.insert) {
                      _cacheRepo.upsertMessage(result.data);
                    } else {
                      _cacheRepo.updateMessage(result.data);
                    }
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
    final lastSync = _cacheRepo.lastSyncTimestamp;

    // 1. Cold start: regular initial fetch
    if (lastSync == null) {
      final result = await fetchPage();
      if (result is Success<MessagePage, Object>) {
        _cacheRepo.cacheMessages(result.data.messages);
      }
      return;
    }

    try {
      final since = lastSync.toUtc().toIso8601String();
      // Taken before any request, so messages arriving meanwhile are safe.
      final loadedIds = _cacheRepo.syncedIds;

      // 2. New or edited rows. The server caps a response, so read until empty.
      final deltaRows = <Map<String, dynamic>>[];
      while (true) {
        final rows = await _client
            .from('messages')
            .select()
            .eq('space_id', spaceId)
            .or('created_at.gt.$since,last_edited_at.gt.$since')
            .order('created_at', ascending: true)
            .range(deltaRows.length, deltaRows.length + 499);
        if (rows.isEmpty) break;
        deltaRows.addAll(rows);
      }

      final added = <Message>[];
      for (final message in await _decryptRows(deltaRows)) {
        if (message.sortTime.isAfter(lastSync)) {
          added.add(message);
        } else {
          _cacheRepo.updateMessage(message);
        }
      }
      if (added.isNotEmpty) {
        _cacheRepo.cacheMessages(added);
      }

      // 3. Drop loaded messages the server no longer has. Chunked to keep
      //    the request URL short.
      final existingIds = <String>{};
      for (var i = 0; i < loadedIds.length; i += 100) {
        final rows = await _client
            .from('messages')
            .select('id')
            .eq('space_id', spaceId)
            .inFilter('id', loadedIds.skip(i).take(100).toList());
        existingIds.addAll(rows.map((row) => row['id'] as String));
      }
      _cacheRepo.pruneMissing(checked: loadedIds, existing: existingIds);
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
      repliedTo: repliedTo,
      createdAt: payload.createdAt,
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
