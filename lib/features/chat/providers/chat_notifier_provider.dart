import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/features/chat/enums/app_postgres_change_event.dart';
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
  StreamSubscription? _subscription;

  @override
  Future<List<Message>> build() async {
    ref.onDispose(() {
      _subscription?.cancel();
      _timer?.cancel();
    });
    final chatRepo = ref.watch(chatRepoProvider);
    if (chatRepo == null) {
      return [];
    }
    _subscription = chatRepo.watchMessagesUpdates().listen((data) {
      final (message, id, event) = data;
      _handleMessageUpdate(message, id, event);
    });
    final initialLoad = await chatRepo.fetchMessages();
    if (initialLoad is Success<List<Message>, Object>) {
      return initialLoad.data;
    } else {
      return [];
    }
  }

  void _handleMessageUpdate(
    Message? message,
    String id,
    AppPostgresChangeEvent event,
  ) {
    final currentMessages = state.value ?? [];
    final index = currentMessages.indexWhere((m) => m.id == id);
    late final List<Message> newList;

    if (index != -1) {
      if (event == .delete) {
        newList = currentMessages.toList()..removeAt(index);
      } else {
        newList = currentMessages.toList()..[index] = message!;
      }
    } else {
      if (event == .insert) {
        newList = currentMessages.toList()..insert(0, message!);
      } else {
        newList = currentMessages.toList();
      }
    }
    state = AsyncData(newList);
  }
  // return true if more messages can be loaded.
  Future<bool> loadMore() async{
    final repo = ref.read(chatRepoProvider)!;
    final currentMessages = state.value ?? [];

    final beforeCursor = currentMessages.isNotEmpty
        ? currentMessages.last.timestamp
        : null;
    final messages = await repo.fetchMessages(beforeCursor: beforeCursor);
    if (messages is Success<List<Message>, Object>) {
      final newMessages = messages.data;
      if (newMessages.isEmpty) {
        return Future.value(false);
      } else {
        state = AsyncData([...currentMessages, ...newMessages]);
        return Future.value(true);
      }
    }
    return Future.value(true);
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
