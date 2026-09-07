import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/repos/chat_repo.dart';
import 'package:cloudna/features/chat/repos/realtime_indicators_repo.dart';
import 'package:cloudna/features/chat/use-cases/send_message_use_case.dart';
import 'package:cross_file/cross_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_notifier_provider.g.dart';

@Riverpod(keepAlive: true)
class ChatNotifier extends _$ChatNotifier {
  Timer? _timer;
  bool _isTyping = false;

  @override
  Stream<List<Message>> build() {
    final chatRepo = ref.watch(chatRepoProvider);
    if (chatRepo == null) {
      return Stream.value([]);
    }
    return chatRepo.watchEncryptedMessages().asyncMap((
      encryptedMessages,
    ) async {
      final decryptedMessages = <Message>[];
      final currentMessages = state.value ?? [];
      for (final encryptedMessage in encryptedMessages) {
        final index = currentMessages.indexWhere(
          (message) =>
              message.id == encryptedMessage.id &&
              encryptedMessage.lastEditedAt == message.lastEditedAt,
        );
        if (index != -1) {
          final status = currentMessages[index].status;
          decryptedMessages.insert(
            0,
            currentMessages[index].copyWith(
              status: status == MessageStatus.sending
                  ? MessageStatus.sent
                  : status,
            ),
          );
        } else {
          final result = await chatRepo.decryptMessage(encryptedMessage);
          switch (result) {
            case Success<Message, Object>(data: final message):
              decryptedMessages.insert(0, message);
              break;
            case Failure<void, Object>():
              break;
          }
        }
      }
      return decryptedMessages;
    });
  }

  void onTextChanged() {
    if (!_isTyping) {
      _isTyping = true;
      _sendTyping(true);
    }

    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 3), () {
      _isTyping = false;
      _sendTyping(false);
    });
  }

  Future<void> deleteMessage(String messageId) async {
    final chatRepo = ref.read(chatRepoProvider);
    if (chatRepo == null) return;
    final oldList = state.value ?? [];
    state = AsyncData(
      oldList.where((message) => message.id != messageId).toList(),
    );
    final result = await chatRepo.deleteMessage(messageId);
    switch (result) {
      case Success<void, Object>():
        break;
      case Failure<void, Object>():
        state = AsyncData(oldList);
    }
  }

  Future<void> editMessage(String messageId, newText) {
    final chatRepo = ref.read(chatRepoProvider);
    if (chatRepo == null) return Future.value();
    final oldList = state.value ?? [];
    final index = oldList.indexWhere((message) => message.id == messageId);
    if (index == -1) return Future.value();
    final updatedMessage = oldList[index].copyWith(
      text: newText,
      lastEditedAt: DateTime.now().toUtc(),
    );
    final newList = List<Message>.from(oldList)..[index] = updatedMessage;
    state = AsyncData(newList);
    return chatRepo.editMessage(updatedMessage).then((result) {
      switch (result) {
        case Success<void, Object>():
          break;
        case Failure<void, Object>():
          state = AsyncData(oldList);
      }
    });
  }

  Future<void> _sendTyping(bool isTyping) async {
    final realtimeRepo = ref.read(realtimeIndicatorsRepoProvider);
    final userId = ref.read(authStateProvider).user?.id;
    if (userId == null) return;
    await realtimeRepo.sendTyping(isTyping: isTyping, userId: userId);
  }

  Future<void> sendMessage(String? text, XFile? file) async {
    _timer?.cancel();
    if (_isTyping) {
      _isTyping = false;
      _sendTyping(false);
    }
    ref
        .read(sendMessageUseCaseProvider)
        .call(text: text, attachment: file)
        .listen((message) {
          final messages = List<Message>.of(state.value ?? []);
          final index = messages.indexWhere((m) => m.id == message.id);
          if (index == -1) {
            messages.insert(0, message);
          } else {
            messages[index] = message;
          }
          state = AsyncData(messages);
        });
  }
}
