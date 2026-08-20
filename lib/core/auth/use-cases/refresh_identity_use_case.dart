import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'refresh_identity_use_case.g.dart';

@riverpod
RefreshIdentityUseCase refreshIdentityUseCase(Ref ref) {
  final authService = ref.watch(supabaseAuthServiceProvider);
  final identityRepository = ref.watch(identityRepositoryProvider);
  return RefreshIdentityUseCase(authService, identityRepository);
}

class RefreshIdentityUseCase {
  final AuthService _authService;
  final IIdentityRepository _identityRepository;

  const RefreshIdentityUseCase(this._authService, this._identityRepository);

  Future<Result<String?, Object>> call() async {
    final identityResult = await _identityRepository.generateIdentity();
    if (identityResult is Failure<(String, AppKeyPair), Object>) {
      return Failure(identityResult.error);
    }
    final (phrase, keyPair) =
        (identityResult as Success<(String, AppKeyPair), Object>).data;
    final updateResult = await _authService.updateUser(
      publicKeyBase64: keyPair.publicKeyBase64,
    );
    if (updateResult is Failure<void, Object>) {
      await _identityRepository.clearIdentity();
      return Failure(updateResult.error);
    }
    return Success(phrase);
  }
}
