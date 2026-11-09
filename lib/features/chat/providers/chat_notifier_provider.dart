import 'dart:async';
import 'dart:math';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/features/chat/enums/loading_more_mode.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/repos/chat_repo.dart';
import 'package:cloudna/features/chat/repos/messages_cache_repo.dart';
import 'package:cloudna/features/chat/repos/realtime_indicators_repo.dart';
import 'package:cloudna/features/chat/use-cases/send_message_use_case.dart';
import 'package:cross_file/cross_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_notifier_provider.g.dart';

@Riverpod(keepAlive: true)
class ChatNotifier extends _$ChatNotifier {
  Timer? _timer;
  bool _isTyping = false;
  late IChatRepo _chatRepo;
  late IMessagesCacheRepo _cacheRepo;
  late IRealtimeIndicatorsRepo _realtimeRepo;
  StreamSubscription? _subscription;

  @override
  Future<List<Message>> build() async {
    ref.onDispose(() {
      _subscription?.cancel();
    });
    _cacheRepo = ref.watch(messagesCacheRepoProvider);
    _chatRepo = ref.watch(chatRepoProvider)!;
    _realtimeRepo = ref.watch(realtimeIndicatorsRepoProvider);
    _chatRepo.startListening();
    _subscribeToLiveStream();
    return _cacheRepo.currentMessage;
  }

  void _subscribeToLiveStream() {
    final cacheRepo = ref.read(messagesCacheRepoProvider);
    _subscription = cacheRepo.messagesStream.listen((messages) {
      state = AsyncData(messages);
    });
  }

  void returnToLive() {
    state = AsyncData(_cacheRepo.currentMessage);
    _subscribeToLiveStream();
  }

  Future<void> loadAround(String id) async {
    _subscription?.cancel();
    final cachedMessages = _cacheRepo.currentMessage;
    final index = cachedMessages.indexWhere((message) => message.id == id);
    if (index != -1) {
      final startIndex = max(0, index - 20);
      final endIndex = min(cachedMessages.length, index + 20);
      state = AsyncData(cachedMessages.sublist(startIndex, endIndex));
    }
  }

  Future<bool> loadMore(LoadingMoreMode mode) async {
    final currentMessages = state.value ?? [];
    if (currentMessages.isEmpty) {
      return Future.value(false);
    }
    late Message cursorMessage;
    if (mode == LoadingMoreMode.older) {
      cursorMessage = currentMessages.last;
    } else {
      cursorMessage = currentMessages.first;
    }
    final localFetch = _cacheRepo.loadMore(cursorMessage.id, mode);
    late List<Message> newMessages;
    if (localFetch.isNotEmpty) {
      newMessages = localFetch;
    } else {
      state = AsyncLoading();
      final remoteFetch = await _chatRepo.fetchMessages(
        cursor: cursorMessage.timestamp,
        mode: mode,
      );
      if (remoteFetch is Failure) {
        return Future.value(false);
      }
      newMessages = _cacheRepo.loadMore(cursorMessage.id, mode);
    }
    state = AsyncData(
      mode == LoadingMoreMode.older
          ? [...currentMessages, ...newMessages]
          : [...newMessages, ...currentMessages],
    );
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
    final oldList = state.value ?? [];
    state = AsyncData(
      oldList.where((message) => message.id != messageId).toList(),
    );
    final result = await _chatRepo.deleteMessage(messageId);
    switch (result) {
      case Success<void, Object>():
        break;
      case Failure<void, Object>():
        state = AsyncData(oldList);
    }
  }

  Future<void> editMessage(String messageId, newText) {
    final oldList = state.value ?? [];
    final index = oldList.indexWhere((message) => message.id == messageId);
    if (index == -1) return Future.value();
    final updatedMessage = oldList[index].copyWith(
      text: newText,
      lastEditedAt: DateTime.now().toUtc(),
    );
    final newList = List<Message>.from(oldList)..[index] = updatedMessage;
    _cacheRepo.upsertMessage(updatedMessage);
    state = AsyncData(newList);
    return _chatRepo.editMessage(updatedMessage).then((result) {
      switch (result) {
        case Success<void, Object>():
          break;
        case Failure<void, Object>():
          state = AsyncData(oldList);
      }
    });
  }

  Future<void> _sendTyping(bool isTyping) async {
    final userId = ref.read(authStateProvider).user?.id;
    if (userId == null) return;
    await _realtimeRepo.sendTyping(isTyping: isTyping, userId: userId);
  }

  Future<void> sendMessage(
    String? text,
    XFile? file,
    String? repliedToId,
  ) async {
    _timer?.cancel();
    if (_isTyping) {
      _isTyping = false;
      _sendTyping(false);
    }
    ref
        .read(sendMessageUseCaseProvider)
        .call(text: text, attachment: file, repliedToId: repliedToId);
  }
}
