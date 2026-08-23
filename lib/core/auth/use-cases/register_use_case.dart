import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/models/user_identity.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_use_case.g.dart';

@riverpod
RegisterUseCase registerUseCase(Ref ref) {
  final identityRepository = ref.watch(identityRepositoryProvider);
  final authService = ref.watch(supabaseAuthServiceProvider);

  return RegisterUseCase(identityRepository, authService);
}

class RegisterUseCase {
  final IIdentityRepository _identityRepository;
  final AuthService _authService;

  const RegisterUseCase(this._identityRepository, this._authService);

  Future<Result<String, Object>> call() async {
    final identityResult = await _identityRepository.generateIdentity();
    if (identityResult is Failure<UserIdentity, Object>) {
      return Failure(identityResult.error);
    }
    final userIdentity = (identityResult as Success<UserIdentity, Object>).data;
    print(userIdentity);
    final registrationResult = await _authService.register(
      userTag: userIdentity.userTag,
      password: userIdentity.generatedPassword,
      publicKeyBase64: userIdentity.publicKeyBase64,
    );
    return switch (registrationResult) {
      Success<void, Object> _ => Success(userIdentity.phrase),
      Failure<void, Object> failure => Failure(failure.error),
    };
  }
}
