import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/features/chat/enums/loading_more_mode.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/repos/chat_repo.dart';
import 'package:cloudna/features/chat/repos/messages_cache_repo.dart';
import 'package:cloudna/features/chat/repos/realtime_indicators_repo.dart';
import 'package:cloudna/features/chat/states/chat_notifier_state.dart';
import 'package:cloudna/features/chat/use-cases/send_message_use_case.dart';
import 'package:cross_file/cross_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_notifier_provider.g.dart';

/// UI state record returned by [ChatNotifier].
///
/// Combines the asynchronous message list with the notifier's opaque
/// UI flags (loading, paging, jump state, etc.).
typedef ChatUIState = ({List<Message> messages, ChatNotifierState ui});

/// The single owner of all chat UI state.
///
/// * Holds the [messages] list (via [AsyncNotifier]).
/// * Holds [ChatNotifierState] for loading / paging / jump / detached flags.
/// * Calls the repositories directly and reacts to the [Result] they return
///   (optimistic updates, rollbacks, etc.).
@Riverpod(keepAlive: true)
class ChatNotifier extends _$ChatNotifier {
  Timer? _timer;
  bool _isTyping = false;
  StreamSubscription? _subscription;
  ChatNotifierState _uiState = const ChatNotifierState();

  /// Changes whenever a different list is shown, so that a page requested
  /// for the previous one is dropped.
  int _viewId = 0;

  /// Changes on every jump or return, so that a slow jump can't override it.
  int _jumpId = 0;

  /// Convenience getter for the current opaque UI flags.
  ChatNotifierState get uiState => _uiState;

  // ── Repositories ────────────────────────────────────────────────────

  IChatRepo get _chatRepo => ref.read(chatRepoProvider)!;
  IMessagesCacheRepo get _cacheRepo => ref.read(messagesCacheRepoProvider);

  // ── Convenience accessors ───────────────────────────────────────────

  List<Message> get currentMessages => state.value?.messages ?? [];

  // ── Build ───────────────────────────────────────────────────────────

  @override
  Future<ChatUIState> build() async {
    ref.onDispose(() {
      _subscription?.cancel();
    });
    final chatRepo = ref.watch(chatRepoProvider)!;
    chatRepo.startListening();
    _subscribeToLiveStream();
    return (messages: _cacheRepo.currentMessage, ui: _uiState);
  }

  void _subscribeToLiveStream() {
    _subscription?.cancel();
    _subscription = _cacheRepo.messagesStream.listen((_) => _publish());
  }

  /// The list on screen: the around cache after a jump, otherwise live.
  List<Message> get _visibleMessages => _cacheRepo.hasAroundCache
      ? _cacheRepo.aroundCache
      : _cacheRepo.currentMessage;

  /// Emit the visible messages + UI state together.
  void _publish() {
    state = AsyncData((messages: _visibleMessages, ui: _uiState));
  }

  // ── UI-state setters (purely local, no repo calls) ──────────────────

  void setJumpedToMessageId(String? value) {
    _uiState = _uiState.copyWith(jumpedToMessageId: value);
    _publish();
  }

  void setHighlightJumpedTo(bool value) {
    _uiState = _uiState.copyWith(highlightJumpedTo: value);
    _publish();
  }

  // ── Dedicated getters for the UI flags ──────────────────────────────

  bool get isLoadingOlder => _uiState.isLoadingOlder;
  bool get isLoadingNewer => _uiState.isLoadingNewer;
  bool get hasOlder => _uiState.hasOlder;
  bool get hasNewer => _uiState.hasNewer;
  bool get detachedMode => _uiState.detachedMode;
  String? get jumpedToMessageId => _uiState.jumpedToMessageId;
  bool get highlightJumpedTo => _uiState.highlightJumpedTo;

  // ── Pagination ──────────────────────────────────────────────────────

  /// Load the page before the oldest visible message.
  ///
  /// Returns whether more may remain. A failed request leaves [hasOlder]
  /// untouched so that scrolling again retries.
  Future<bool> loadOlderMessages() async {
    if (_uiState.isLoadingOlder || !_uiState.hasOlder) return false;
    final messages = currentMessages;
    if (messages.isEmpty) return false;

    final viewId = _viewId;
    final inAround = _cacheRepo.hasAroundCache;
    _uiState = _uiState.copyWith(isLoadingOlder: true);
    _publish();

    final result = await _chatRepo.fetchPage(
      cursor: messages.last.sortTime,
      mode: LoadingMoreMode.older,
    );
    if (viewId != _viewId) return false;

    switch (result) {
      case Success<MessagePage, Object>(:final data):
        inAround
            ? _cacheRepo.extendAroundCache(data.messages)
            : _cacheRepo.cacheMessages(data.messages);
        _uiState = _uiState.copyWith(
          isLoadingOlder: false,
          hasOlder: data.hasMore,
        );
        _publish();
        return data.hasMore;
      case Failure<MessagePage, Object>():
        _uiState = _uiState.copyWith(isLoadingOlder: false);
        _publish();
        return false;
    }
  }

  /// Load the page after the newest visible message of the around cache,
  /// returning to live once it reaches the live list.
  Future<bool> loadNewerMessages() async {
    if (_uiState.isLoadingNewer || !_uiState.hasNewer) return false;
    if (!_cacheRepo.hasAroundCache || currentMessages.isEmpty) return false;

    final viewId = _viewId;
    _uiState = _uiState.copyWith(isLoadingNewer: true);
    _publish();

    final result = await _chatRepo.fetchPage(
      cursor: currentMessages.first.sortTime,
      mode: LoadingMoreMode.newer,
    );
    if (viewId != _viewId) return false;

    switch (result) {
      case Success<MessagePage, Object>(:final data):
        _cacheRepo.extendAroundCache(data.messages);
        if (!data.hasMore || _cacheRepo.aroundOverlapsMain) {
          _cacheRepo.mergeAroundToMain();
          _showLive();
          return false;
        }
        _uiState = _uiState.copyWith(isLoadingNewer: false);
        _publish();
        return true;
      case Failure<MessagePage, Object>():
        _uiState = _uiState.copyWith(isLoadingNewer: false);
        _publish();
        return false;
    }
  }

  /// Show the message [id], fetching a window around it if it isn't in the
  /// live list. Returns false when it can't be loaded; the visible messages
  /// are then left as they were.
  Future<bool> loadAround(String id) async {
    final jumpId = ++_jumpId;
    if (_cacheRepo.currentMessage.any((m) => m.id == id)) {
      _cacheRepo.clearAroundCache();
      _showLive(jumpedToMessageId: id);
      return true;
    }

    final result = await _chatRepo.fetchAround(id);
    // Superseded: report success so the caller doesn't undo the newer action.
    if (jumpId != _jumpId) return true;

    switch (result) {
      case Success<MessageWindow, Object>(:final data):
        if (!data.messages.any((m) => m.id == id)) return false;
        _cacheRepo.setAroundMessages(data.messages);
        if (!data.hasNewer || _cacheRepo.aroundOverlapsMain) {
          _cacheRepo.mergeAroundToMain();
          _showLive(jumpedToMessageId: id);
          return true;
        }
        _viewId++;
        _uiState = _uiState.copyWith(
          detachedMode: true,
          hasOlder: data.hasOlder,
          hasNewer: true,
          isLoadingOlder: false,
          isLoadingNewer: false,
          jumpedToMessageId: id,
        );
        _publish();
        return true;
      case Failure<MessageWindow, Object>():
        return false;
    }
  }

  /// Switch the UI flags to the live list and emit it.
  void _showLive({String? jumpedToMessageId}) {
    _viewId++;
    _uiState = _uiState.copyWith(
      detachedMode: false,
      hasOlder: true,
      hasNewer: false,
      isLoadingOlder: false,
      isLoadingNewer: false,
      jumpedToMessageId: jumpedToMessageId,
      highlightJumpedTo: false,
    );
    _publish();
  }

  /// Discard the around cache and show the newest messages. It is not merged:
  /// there may be unloaded messages between it and the live list.
  void returnToLive() {
    _jumpId++;
    _cacheRepo.clearAroundCache();
    _showLive();
  }

  // ── CRUD (optimistic updates + rollback on failure) ─────────────────

  Future<void> deleteMessage(String messageId) async {
    final restore = _cacheRepo.removeMessage(messageId);
    _publish();

    final result = await _chatRepo.deleteMessage(messageId);
    switch (result) {
      case Success<void, Object>():
        break;
      case Failure<void, Object>():
        restore();
        _publish();
    }
  }

  Future<void> editMessage(String messageId, String newText) async {
    final original = _cacheRepo.getMessage(messageId);
    if (original == null) return;

    final updatedMessage = original.copyWith(
      text: newText,
      lastEditedAt: DateTime.now().toUtc(),
    );
    _cacheRepo.updateMessage(updatedMessage);
    _publish();

    final result = await _chatRepo.editMessage(updatedMessage);
    switch (result) {
      case Success<void, Object>():
        break;
      case Failure<void, Object>():
        _cacheRepo.updateMessage(original);
        _publish();
    }
  }

  // ── Typing ──────────────────────────────────────────────────────────

  void onTextChanged() {
    if (!_isTyping) {
      _isTyping = true;
      _broadcastTyping(true);
    }

    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 3), () {
      _isTyping = false;
      _broadcastTyping(false);
    });
  }

  Future<void> _broadcastTyping(bool isTyping) async {
    final userId = ref.read(authStateProvider).user?.id;
    if (userId == null) return;
    await ref
        .read(realtimeIndicatorsRepoProvider)
        .sendTyping(isTyping: isTyping, userId: userId);
  }

  // ── Send (delegates to use-case which handles cache + remote) ───────

  Future<void> sendMessage(
    String? text,
    XFile? file,
    String? repliedToId,
  ) async {
    _timer?.cancel();
    if (_isTyping) {
      _isTyping = false;
      _broadcastTyping(false);
    }
    ref
        .read(sendMessageUseCaseProvider)
        .call(text: text, attachment: file, repliedToId: repliedToId);
    // A sent message is only visible in the live list. This runs after the
    // call above, which looks up the quoted message before its first await.
    if (_cacheRepo.hasAroundCache) returnToLive();
  }
}