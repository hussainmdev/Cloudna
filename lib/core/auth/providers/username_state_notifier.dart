import 'dart:async';

import 'package:cloudna/core/services/users_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'username_state_notifier.g.dart';

@riverpod
class UsernameStateNotifier extends _$UsernameStateNotifier {
  Timer? _timer;

  @override
  FutureOr<bool?> build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return null;
  }

  Future<void> onUsernameChanged(String username) async {
    _timer?.cancel();
    final usernameError = Validator.validateUsername(username);
    if (usernameError != null) {
      state = AsyncValue.error(usernameError, StackTrace.current);
      return;
    }
    state = const AsyncLoading();
    _timer = Timer(const Duration(milliseconds: 500), () async {
      state = await AsyncValue.guard(() async {
        final repo = ref.read(supabaseUsersServiceProvider);
        final result = await repo.isUsernameAvailable(username);
        return switch (result) {
          Success success => success.data,
          Failure failure => throw failure.error,
        };
      });
    });
  }
}
