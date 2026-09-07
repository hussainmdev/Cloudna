import 'dart:async';

import 'package:cloudna/features/chat/providers/chat_channel_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'realtime_indicators_repo.g.dart';

@riverpod
IRealtimeIndicatorsRepo realtimeIndicatorsRepo(Ref ref) {
  final channel = ref.watch(chatChannelProvider);
  final repo = RealtimeIndicatorsRepo(channel);
  ref.onDispose(() {
    repo.dispose();
  });
  return repo;
}

abstract class IRealtimeIndicatorsRepo {
  Stream<bool> get onlineStream;

  Stream<bool> get typingStream;

  Future<void> connect(String currentUserId);

  Future<void> sendTyping({required bool isTyping, required String userId});

  void dispose();
}

class RealtimeIndicatorsRepo implements IRealtimeIndicatorsRepo {
  final RealtimeChannel _channel;
  bool _isOnline = false;

  final _onlineController = StreamController<bool>.broadcast();
  final _typingController = StreamController<bool>.broadcast();

  @override
  Stream<bool> get onlineStream async* {
    yield _isOnline;
    yield* _onlineController.stream;
  }

  @override
  Stream<bool> get typingStream => _typingController.stream;

  RealtimeIndicatorsRepo(this._channel);

  @override
  Future<void> connect(String currentUserId) async {
    _channel
        .onPresenceSync((_) => _updateOnline(currentUserId))
        .onPresenceJoin((_) => _updateOnline(currentUserId))
        .onPresenceLeave((_) {
          _updateOnline(currentUserId);
          if (!_typingController.isClosed) {
            _typingController.add(false);
          }
        })
        .onBroadcast(
          event: 'typing',
          callback: (data) {
            final userId = data['user_id'] as String;
            if (userId == currentUserId) return;
            _typingController.add(data['is_typing'] as bool);
          },
        )
        .subscribe((status, error) async {
          if (status != RealtimeSubscribeStatus.subscribed) return;
          await _channel.track({'user_id': currentUserId});
        });
  }

  @override
  Future<void> sendTyping({
    required bool isTyping,
    required String userId,
  }) async {
    await _channel.sendBroadcastMessage(
      event: 'typing',
      payload: {'user_id': userId, 'is_typing': isTyping},
    );
  }

  void _updateOnline(String currentUserId) {
    final presenceStates = _channel.presenceState();
    bool isOtherUserOnline = false;

    for (final state in presenceStates) {
      for (final presence in state.presences) {
        final payloadUserId = presence.payload['user_id'];
        if (payloadUserId != null &&
            payloadUserId.toString() != currentUserId) {
          isOtherUserOnline = true;
          break;
        }
      }
      if (isOtherUserOnline) break;
    }

    _isOnline = isOtherUserOnline;

    if (!_onlineController.isClosed) {
      _onlineController.add(_isOnline);
    }
  }

  @override
  void dispose() async {
    try {
      await _channel.untrack();
      await _channel.unsubscribe();
    } catch (_) {
      // Catch network-closed errors during teardown
    }
    if (!_onlineController.isClosed) await _onlineController.close();
    if (!_typingController.isClosed) await _typingController.close();
  }
}
