import 'package:cloudna/core/auth/enums/auth_status.dart';
import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/app_auth_state.dart';
import 'package:cloudna/core/providers/crypto_state_provider.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_state_provider.g.dart';

@riverpod
Stream<Result<AppUser?, Object>> authStateChange(Ref ref) {
  final repo = ref.watch(supabaseAuthServiceProvider);
  return repo.authStateChange;
}

@Riverpod(keepAlive: true)
AppAuthState authState(Ref ref) {
  final cryptoState = ref.watch(cryptoStateProvider).value;
  final authAsync = ref.watch(authStateChangeProvider);
  if (authAsync.isLoading){
    return AppAuthState(status: AuthStatus.initial);
  }
  final authResult = authAsync.value;
  if (authResult == null) {
    return AppAuthState(status: AuthStatus.unauthenticated);
  }
  return switch (authResult) {
    Success<AppUser?, Object> success =>
      success.data == null
          ? AppAuthState(status: AuthStatus.unauthenticated)
          : AppAuthState(
              status: cryptoState?.hasKeyPair == false
                  ? AuthStatus.authenticatedWithoutKey
                  : AuthStatus.authenticated,
              user: success.data,
            ),
    Failure<AppUser?, Object> _ => AppAuthState(
      status: AuthStatus.unauthenticated,
    ),
  };
}
