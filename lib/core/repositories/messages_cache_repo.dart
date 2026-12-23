import 'dart:async';

import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'messages_cache_repo.g.dart';

@Riverpod(keepAlive: true)
IMessagesCacheRepo messagesCacheRepo(Ref ref) {
  return MessagesCacheRepo();
}

/// In-memory messages, held in two newest-first lists:
///
/// * the **live** list: an unbroken run ending at the newest message;
/// * the **around** list: an unbroken run of older history being viewed
///   after a jump.
abstract class IMessagesCacheRepo {
  bool get isInitialLoaded;

  /// Fires with the live list whenever either list changes.
  Stream<List<Message>> get messagesStream;

  List<Message> get currentMessage;

  DateTime? get lastSyncTimestamp;

  /// Temporary cache for messages fetched around a target message.
  List<Message> get aroundCache;

  /// Whether the temporary around cache is active.
  bool get hasAroundCache;

  /// Whether the around cache has reached the live list.
  bool get aroundOverlapsMain;

  /// Ids of loaded messages that are known to be on the server.
  List<String> get syncedIds;

  /// Add or replace [messages] in the live list.
  void cacheMessages(List<Message> messages);

  /// Add or replace a new message in the live list.
  void upsertMessage(Message message);

  /// Replace [message] wherever it is loaded; ignored if it isn't.
  void updateMessage(Message message);

  /// Remove the [checked] ids that are not in [existing].
  void pruneMissing({
    required Iterable<String> checked,
    required Set<String> existing,
  });

  /// Remove from both lists. Returns a callback that puts the message back.
  void Function() removeMessage(String id);

  Message? getMessage(String id);

  /// Replace the temporary around cache with [messages].
  /// Clears any previous around cache.
  void setAroundMessages(List<Message> messages);

  /// Add a page to the around cache.
  void extendAroundCache(List<Message> messages);

  /// Merge all messages from the around cache into the main cache,
  /// then clear the around cache. Only safe when the two lists touch.
  void mergeAroundToMain();

  /// Clear the temporary around cache without merging.
  void clearAroundCache();

  /// clear all messages cached in both lists.
  void clearAll();
}

class MessagesCacheRepo implements IMessagesCacheRepo {
  MessagesCacheRepo();

  final List<Message> _cache = [];
  final List<Message> _aroundCache = [];
  bool _isInitialLoaded = false;
  bool _hasAroundCache = false;
  final _controller = StreamController<List<Message>>.broadcast();

  @override
  Stream<List<Message>> get messagesStream => _controller.stream;

  @override
  bool get isInitialLoaded => _isInitialLoaded;

  @override
  bool get hasAroundCache => _hasAroundCache;

  @override
  List<Message> get aroundCache => List.unmodifiable(_aroundCache);

  @override
  List<Message> get currentMessage => List.unmodifiable(_cache);

  @override
  bool get aroundOverlapsMain {
    final liveIds = {for (final m in _cache) m.id};
    return _aroundCache.any((m) => liveIds.contains(m.id));
  }

  @override
  List<String> get syncedIds => {
    for (final m in _cache.followedBy(_aroundCache))
      if (m.status == MessageStatus.sent) m.id,
  }.toList();

  @override
  Message? getMessage(String id) {
    for (final message in _cache.followedBy(_aroundCache)) {
      if (message.id == id) return message;
    }
    return null;
  }

  @override
  void upsertMessage(Message message) {
    cacheMessages([message]);
  }

  @override
  void cacheMessages(List<Message> messages) {
    _isInitialLoaded = true;
    _addAll(_cache, messages);
    for (final message in messages) {
      _replace(_aroundCache, message);
    }
    _emit();
  }

  @override
  void updateMessage(Message message) {
    final inLive = _replace(_cache, message);
    final inAround = _replace(_aroundCache, message);
    if (inLive || inAround) _emit();
  }

  /// Keep the known server time when a local copy without one replaces it.
  Message _merge(Message old, Message next) =>
      next.copyWith(createdAt: next.createdAt ?? old.createdAt);

  bool _replace(List<Message> list, Message message) {
    final index = list.indexWhere((m) => m.id == message.id);
    if (index == -1) return false;
    list[index] = _merge(list[index], message);
    return true;
  }

  void _addAll(List<Message> list, List<Message> messages) {
    final byId = {for (final m in list) m.id: m};
    for (final message in messages) {
      final old = byId[message.id];
      byId[message.id] = old == null ? message : _merge(old, message);
    }
    list
      ..clear()
      ..addAll(byId.values)
      ..sort((a, b) => b.sortTime.compareTo(a.sortTime));
  }

  void _emit() {
    if (_controller.isClosed) return;
    _controller.add(List.unmodifiable(_cache));
  }

  @override
  DateTime? get lastSyncTimestamp {
    DateTime? latest;
    for (final m in _cache) {
      // Unsent messages say nothing about what has been received.
      var time = m.createdAt;
      if (time == null) continue;
      final editedAt = m.lastEditedAt;
      if (editedAt != null && editedAt.isAfter(time)) time = editedAt;
      if (latest == null || time.isAfter(latest)) latest = time;
    }
    return latest;
  }

  @override
  void pruneMissing({
    required Iterable<String> checked,
    required Set<String> existing,
  }) {
    final deleted = checked.toSet().difference(existing);
    if (deleted.isEmpty) return;
    _cache.removeWhere((m) => deleted.contains(m.id));
    _aroundCache.removeWhere((m) => deleted.contains(m.id));
    _emit();
  }

  @override
  void Function() removeMessage(String id) {
    final message = getMessage(id);
    if (message == null) return () {};
    final wasLive = _cache.any((m) => m.id == id);
    final wasAround = _aroundCache.any((m) => m.id == id);
    _cache.removeWhere((m) => m.id == id);
    _aroundCache.removeWhere((m) => m.id == id);
    _emit();

    return () {
      final restoreAround = wasAround && _hasAroundCache;
      // The around list may have been merged into live in the meantime.
      final merged =
          wasAround &&
          !_hasAroundCache &&
          _cache.isNotEmpty &&
          !message.sortTime.isBefore(_cache.last.sortTime);
      if (restoreAround) _addAll(_aroundCache, [message]);
      if (wasLive || merged) _addAll(_cache, [message]);
      _emit();
    };
  }

  @override
  void setAroundMessages(List<Message> messages) {
    _aroundCache.clear();
    _hasAroundCache = true;
    extendAroundCache(messages);
  }

  @override
  void extendAroundCache(List<Message> messages) {
    if (!_hasAroundCache) return;
    _addAll(_aroundCache, messages);
    _emit();
  }

  @override
  void mergeAroundToMain() {
    if (!_hasAroundCache) return;
    _addAll(_cache, _aroundCache);
    _hasAroundCache = false;
    _aroundCache.clear();
    _emit();
  }

  @override
  void clearAroundCache() {
    _hasAroundCache = false;
    _aroundCache.clear();
    _emit();
  }

  @override
  void clearAll() {
    _cache.clear();
    _aroundCache.clear();
    _hasAroundCache = false;
    _emit();
  }
}
