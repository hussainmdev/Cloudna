import 'package:cloudna/core/crypto/models/user_identity.dart';
import 'package:cloudna/core/identity/identity_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';

part 'login_use_case.g.dart';

@riverpod
LoginUseCase loginUseCase(Ref ref) {
  final identityRepo = ref.watch(identityRepositoryProvider);
  final authService = ref.watch(supabaseAuthServiceProvider);

  return LoginUseCase(identityRepo, authService);
}

class LoginUseCase {
  final IIdentityRepository _identityRepo;
  final AuthService _authService;

  const LoginUseCase(this._identityRepo, this._authService);

  Future<Result<void, Object>> call(String phrase) async {
    final identityResult = await _identityRepo.restoreIdentity(phrase);
    if (identityResult is Failure<UserIdentity, Object>) {
      return Failure(identityResult.error);
    }
    final identity = (identityResult as Success<UserIdentity, Object>).data;
    final loginResult = await _authService.logIn(
      userTag: identity.userTag,
      password: identity.generatedPassword,
    );
    return switch (loginResult) {
      Success<void, Object> _ => Success(null),
      Failure<void, Object> failure => Failure(failure.error),
    };
  }
}
