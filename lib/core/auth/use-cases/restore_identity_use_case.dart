import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/services/identity_key_service.dart';
import 'package:cloudna/core/services/keys_storage_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'restore_identity_use_case.g.dart';

@riverpod
RestoreIdentityUseCase restoreIdentityUseCase(Ref ref) {
  final identityKeyService = ref.watch(identityKeyServiceProvider);
  final keysStorageService = ref.watch(keysStorageServiceProvider);
  final authService = ref.watch(supabaseAuthServiceProvider);
  return RestoreIdentityUseCase(
    identityKeyService,
    keysStorageService,
    authService.publicKeyBase64!,
  );
}

class RestoreIdentityUseCase {
  final IIdentityKeyService _identityKeyService;
  final IKeysStorageService _keysStorageService;
  final String _publicKeyBase64;

  const RestoreIdentityUseCase(
    this._identityKeyService,
    this._keysStorageService,
    this._publicKeyBase64,
  );

  Future<Result<bool, Object>> call(String phrase) async {
    try {
      final keyPair = await _identityKeyService.generateKeyPairFromPhrase(
        phrase,
      );
      if (keyPair.publicKeyBase64 != _publicKeyBase64) return Success(false);
      await _keysStorageService.saveKeyPair(
        privateKey: keyPair.privateKeyBase64,
        publicKey: keyPair.publicKeyBase64,
      );
      return Success(true);
    } catch (e) {
      return Failure(e);
    }
  }
}
