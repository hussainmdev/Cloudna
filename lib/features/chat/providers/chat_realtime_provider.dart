import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/features/chat/models/chat_state.dart';
import 'package:cloudna/features/chat/repos/realtime_indicators_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_realtime_provider.g.dart';

@riverpod
class ChatRealtime extends _$ChatRealtime {
  @override
  Future<ChatState> build() async {
    final userId = ref.watch(authStateProvider).user?.id;
    if (userId == null) {
      return const ChatState(isPartnerOnline: false, isPartnerTyping: false);
    }
    final repo = ref.watch(realtimeIndicatorsRepoProvider);
    await repo.connect(userId);
    final onlineStream = repo.onlineStream;
    final typingStream = repo.typingStream;
    onlineStream.listen((isOnline) {
      _updateState(isOnline: isOnline);
    });
    typingStream.listen((isTyping) {
      _updateState(isTyping: isTyping);
    });
    ref.onDispose(() {
      repo.dispose();
    });
    return const ChatState(isPartnerOnline: false, isPartnerTyping: false);
  }

  void _updateState({bool? isOnline, bool? isTyping}) {
    final currentChatState = state.value;
    state = AsyncData(
      currentChatState?.copyWith(
            isPartnerOnline: isOnline ?? currentChatState.isPartnerOnline,
            isPartnerTyping: isTyping ?? currentChatState.isPartnerTyping,
          ) ??
          ChatState(
            isPartnerOnline: isOnline ?? false,
            isPartnerTyping: isTyping ?? false,
          ),
    );
  }
}
