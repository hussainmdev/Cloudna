import 'dart:async';
import 'dart:convert';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/services/crypto_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/features/chat/enums/app_postgres_change_event.dart';
import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/encrypted_message_payload.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/models/message_payload.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'chat_repo.g.dart';

@Riverpod(keepAlive: true)
IChatRepo? chatRepo(Ref ref) {
  final spaceState = ref.watch(spaceStateProvider).value;
  final userId = ref.watch(authStateProvider).user?.id;
  final cryptoService = ref.watch(cryptoServiceProvider);
  final client = ref.watch(supabaseClientProvider);
  if (spaceState == null || userId == null) return null;
  return ChatRepo(userId, spaceState, cryptoService, client);
}

abstract class IChatRepo {
  Future<Result<void, Object>> sendMessage(Message message);

  Future<Result<List<Message>, Object>> fetchMessages({
    int limit = 30,
    DateTime? beforeCursor,
  });

  Stream<List<EncryptedMessagePayload>> watchEncryptedMessages();

  Stream<(Message? message, String id, AppPostgresChangeEvent event)>
  watchMessagesUpdates();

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

  ChatRepo(this._userId, this._spaceState, this._cryptoService, this._client);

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
    if (id == null || cipherText == null || timestamp == null) {
      throw ArgumentError('Invalid message data');
    }
    return EncryptedMessagePayload(
      id: id,
      ciphertext: cipherText,
      createdAt: createdAT,
      lastEditedAt: lastEditedAt,
      attachmentId: attachmentId,
    );
  }

  @override
  Future<Result<List<Message>, Object>> fetchMessages({
    int limit = 20,
    DateTime? beforeCursor,
  }) async {
    try {
      var query = _client
          .from('messages')
          .select()
          .eq('space_id', _spaceState.spaceId);
      if (beforeCursor != null) {
        query = query.lt('created_at', beforeCursor);
      }
      final rows = await query.order('created_at').limit(limit);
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
      return Success(messages);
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
  Stream<(Message? message, String id, AppPostgresChangeEvent event)>
  watchMessagesUpdates() {
    final spaceId = _spaceState.spaceId;
    final List<(Message? message, String id, AppPostgresChangeEvent event)>
    _cache = [];
    late final StreamController<
      (Message? message, String id, AppPostgresChangeEvent event)
    >
    controller;
    late final RealtimeChannel channel;
    controller =
        StreamController<
          (Message? message, String id, AppPostgresChangeEvent event)
        >(
          onListen: () {
            channel = _client.channel('$spaceId:messages');
            channel.onPostgresChanges(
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
                  final event = AppPostgresChangeEvent.fromSupabaseChangeEvent(
                    payload.eventType,
                  );
                  late final Map<String, dynamic> row;
                  if (event == AppPostgresChangeEvent.delete) {
                    row = payload.oldRecord;
                    final id = row['id'] as String?;
                    if (id == null) {
                      AppLogger.error(
                        'Failed to process message update: missing id in old record',
                      );
                      return;
                    }
                    _cache.add((null, id, event));
                    if (controller.isClosed) return;
                    _cache.map(controller.add);
                    _cache.clear();
                  } else {
                    row = payload.newRecord;
                    final encryptedPayload = _mapRowToEncryptedMessagePayload(
                      row,
                    );
                    final result = await decryptMessage(encryptedPayload);
                    if (result is Success<Message, Object>) {
                      if (controller.isClosed) return;
                      final message = result.data;
                      _cache.add((message, message.id, event));
                      if (controller.isClosed) return;
                      _cache.map(controller.add);
                      _cache.clear();
                    }
                  }
                } catch (e, stackTrace) {
                  AppLogger.error(
                    'Failed to process message update',
                    error: e,
                    stackTrace: stackTrace,
                  );
                }
              },
            );
            channel.subscribe();
          },
          onCancel: () async {
            await _client.removeChannel(channel);
            await controller.close();
          },
        );
    return controller.stream;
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
    final payload = MessagePayload(
      id: message.id,
      text: message.text,
      senderId: _userId,
      clientTimestamp: message.timestamp,
      lastEditedAt: message.lastEditedAt,
      attachment: message.attachment,
    );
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
      );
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

  @override
  Stream<List<EncryptedMessagePayload>> watchEncryptedMessages() {
    return _client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('space_id', _spaceState.spaceId)
        .order('created_at')
        .map((rows) {
          final messages = <EncryptedMessagePayload>[];
          for (final row in rows) {
            final id = row['id'] as String;
            final cipherText = row['ciphertext'] as String;
            final createdAT = DateTime.parse(row['created_at'] as String);
            final lastEditedAt = DateTime.tryParse(
              row['last_edited_at'] as String? ?? '',
            );
            final attachmentId = row['attachment_id'] as String? ?? '';
            messages.add(
              EncryptedMessagePayload(
                id: id,
                ciphertext: cipherText,
                createdAt: createdAT,
                lastEditedAt: lastEditedAt,
                attachmentId: attachmentId,
              ),
            );
          }
          return messages.reversed.toList();
        });
  }

  @override
  Future<Result<void, Object>> sendMessage(Message message) async {
    final payload = MessagePayload(
      id: message.id,
      text: message.text,
      senderId: _userId,
      clientTimestamp: message.timestamp,
      lastEditedAt: message.lastEditedAt,
      attachment: message.attachment,
    );
    try {
      final encryptedPayload = await _cryptoService.encryptBytes(
        bytes: utf8.encode(jsonEncode(payload.toJson())),
        secretKeyBytes: _spaceState.spaceKey,
      );
      final cipherText = base64UrlEncode(encryptedPayload);
      await _client.from('messages').insert({
        'id': message.id,
        'space_id': _spaceState.spaceId,
        'ciphertext': cipherText,
        'attachment_id': message.attachment?.id,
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
