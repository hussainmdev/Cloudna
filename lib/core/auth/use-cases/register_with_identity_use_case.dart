import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_with_identity_use_case.g.dart';

@riverpod
RegisterWithIdentityUseCase registerWithIdentityUseCase(Ref ref) {
  final identityRepository = ref.watch(identityRepositoryProvider);
  final authService = ref.watch(supabaseAuthServiceProvider);

  return RegisterWithIdentityUseCase(identityRepository, authService);
}

class RegisterWithIdentityUseCase {
  final IIdentityRepository _identityRepository;
  final AuthService _authService;

  const RegisterWithIdentityUseCase(
    this._identityRepository,
    this._authService,
  );

  Future<Result<String, Object>> call(String username, String password) async {
    final identityResult = await _identityRepository.generateIdentity();
    if (identityResult is Failure<(String, AppKeyPair), Object>) {
      return Failure(identityResult.error);
    }
    final (phrase, keyPair) =
        (identityResult as Success<(String, AppKeyPair), Object>).data;
    final registrationResult = await _authService.register(
      username: username,
      password: password,
      publicKeyBase64: keyPair.publicKeyBase64,
    );
    if (registrationResult is Failure<void, Object>) {
      await _identityRepository.clearIdentity();
      return Failure(registrationResult.error);
    }
    return Success(phrase);
  }
}
