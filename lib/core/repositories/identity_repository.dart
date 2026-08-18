import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/services/identity_key_service.dart';
import 'package:cloudna/core/services/keys_storage_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'identity_repository.g.dart';

@riverpod
IIdentityRepository identityRepository(Ref ref) {
  final identityKeyService = ref.watch(identityKeyServiceProvider);
  final keysStorageService = ref.watch(keysStorageServiceProvider);
  return IdentityRepository(identityKeyService, keysStorageService);
}

abstract class IIdentityRepository {
  Future<Result<(String phrase, AppKeyPair keyPair), Object>>
  generateIdentity();

  Future<Result<AppKeyPair?, Object>> getIdentity();

  Future<Result<AppKeyPair?, Object>> restoreIdentity(String phrase);

  Future<Result<void, Object>> clearIdentity();
}

class IdentityRepository implements IIdentityRepository {
  final IIdentityKeyService _identityKeyService;
  final IKeysStorageService _keysStorageService;

  IdentityRepository(this._identityKeyService, this._keysStorageService);

  @override
  Future<Result<(String, AppKeyPair), Object>> generateIdentity() async {
    try {
      final phrase = _identityKeyService.generatePhrase();
      final keyPair = await _identityKeyService.generateKeyPairFromPhrase(
        phrase,
      );
      await _keysStorageService.saveKeyPair(
        privateKey: keyPair.privateKeyBase64,
        publicKey: keyPair.publicKeyBase64,
      );
      return Success((phrase, keyPair));
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error generating identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<AppKeyPair?, Object>> getIdentity() async {
    try {
      final privateKey = await _keysStorageService.getPrivateKey();
      final publicKey = _keysStorageService.getPublicKey();
      final keyPair = (privateKey != null && publicKey != null)
          ? AppKeyPair.fromBase64(
              privateKeyBase64: privateKey,
              publicKeyBase64: publicKey,
            )
          : null;
      return Success(keyPair);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error getting identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<AppKeyPair, Object>> restoreIdentity(String phrase) async {
    try {
      final keyPair = await _identityKeyService.generateKeyPairFromPhrase(
        phrase,
      );
      await _keysStorageService.saveKeyPair(
        privateKey: keyPair.privateKeyBase64,
        publicKey: keyPair.publicKeyBase64,
      );
      return Success(keyPair);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error restoring identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> clearIdentity() async {
    try {
      await _keysStorageService.clearAll();
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error clearing identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }
}
