import 'package:cloudna/core/auth/use-cases/register_use_case.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/use-cases/login_use_case.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {}

  Future<String?> register() async {
    state = const AsyncLoading();
    final result = await ref.read(registerUseCaseProvider).call();
    switch (result) {
      case Success<String, Object> success:
        state = const AsyncData(null);
        return success.data;
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.empty);
        return null;
    }
  }

  Future<void> logOut() async {
    final result = await ref.read(supabaseAuthServiceProvider).logOut();
    switch (result) {
      case Success<void, Object> _:
        state = const AsyncData(null);
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.empty);
    }
  }

  Future<bool> login(String phrase) async {
    state = const AsyncLoading();
    final result = await ref.read(loginUseCaseProvider).call(phrase);
    switch (result) {
      case Success<void, Object> _:
        state = const AsyncData(null);
        return true;
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.empty);
        return false;
    }
  }
}
