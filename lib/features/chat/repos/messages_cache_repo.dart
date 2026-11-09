import 'dart:async';
import 'dart:math';

import 'package:cloudna/features/chat/enums/loading_more_mode.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'messages_cache_repo.g.dart';

@Riverpod(keepAlive: true)
IMessagesCacheRepo messagesCacheRepo(Ref ref) {
  return MessagesCacheRepo();
}

abstract class IMessagesCacheRepo {
  bool get isInitialLoaded;

  Stream<List<Message>> get messagesStream;

  List<Message> get currentMessage;

  DateTime? get lastSyncTimestamp;

  void cacheMessages(List<Message> messages);

  void upsertMessage(Message message);

  void pruneDeleted(List<String> ids);

  void removeMessage(String id);

  Message? getMessage(String id);

  List<Message> loadMore(String id, LoadingMoreMode mode);
}

class MessagesCacheRepo implements IMessagesCacheRepo {
  MessagesCacheRepo();

  final List<Message> _cache = [];
  bool _isInitialLoaded = false;
  final _controller = StreamController<List<Message>>.broadcast();

  @override
  Stream<List<Message>> get messagesStream => _controller.stream;

  @override
  bool get isInitialLoaded => _isInitialLoaded;

  @override
  Message? getMessage(String id) {
    try {
      return _cache.firstWhere((message) => message.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  void upsertMessage(Message message) {
    _upsert(message);
    _emit();
  }

  @override
  void cacheMessages(List<Message> messages) {
    if (!_isInitialLoaded) {
      _isInitialLoaded = true;
    }
    messages.forEach(_upsert);
    _sortCache();
    _emit();
  }

  void _upsert(Message message) {
    final index = _cache.indexWhere((m) => m.id == message.id);
    if (index != -1) {
      _cache[index] = message;
    } else {
      _cache.insert(0, message);
    }
  }

  void _emit() {
    if (_controller.isClosed) return;
    _controller.add(List.unmodifiable(_cache));
  }

  void _sortCache() {
    _cache.sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  @override
  List<Message> get currentMessage => List.unmodifiable(_cache);

  @override
  DateTime? get lastSyncTimestamp {
    if (_cache.isEmpty) return null;

    return _cache
        .map((m) {
          if (m.lastEditedAt != null && m.lastEditedAt!.isAfter(m.timestamp)) {
            return m.lastEditedAt!;
          }
          return m.timestamp;
        })
        .reduce((a, b) => a.isAfter(b) ? a : b);
  }

  @override
  void pruneDeleted(List<String> ids) {
    ids.forEach(removeMessage);
    _emit();
  }

  @override
  void removeMessage(String id) {
    final index = _cache.indexWhere((message) => message.id == id);
    if (index != -1) {
      _cache.removeAt(index);
      _emit();
    }
  }

  @override
  List<Message> loadMore(String id, LoadingMoreMode mode) {
    final index = _cache.indexWhere((message) => message.id == id);
    if (index != -1) {
      if (mode == LoadingMoreMode.newer) {
        final startIndex = max(index - 20, 0);
        return _cache.sublist(startIndex, index);
      } else {
        final endIndex = min(index + 21, _cache.length);
        return _cache.sublist(index + 1, endIndex);
      }
    }
    return [];
  }
}
