import 'package:cloudna/core/crypto/models/app_key_pair.dart';
import 'package:cloudna/core/crypto/models/user_identity.dart';
import 'package:cloudna/core/crypto/user_identity_service.dart';
import 'package:cloudna/core/identity/keys_storage_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'identity_repository.g.dart';

@riverpod
IIdentityRepository identityRepository(Ref ref) {
  final identityKeyService = ref.watch(userIdentityServiceProvider);
  final keysStorageService = ref.watch(keysStorageServiceProvider);
  return IdentityRepository(identityKeyService, keysStorageService);
}

abstract class IIdentityRepository {
  Future<Result<UserIdentity, Object>> generateIdentity();

  Future<Result<AppKeyPair?, Object>> getIdentity();

  Result<bool, Object> isPhraseStored();

  Future<Result<void, Object>> markPhraseAsStored();

  Future<Result<UserIdentity, Object>> restoreIdentity(String recoveryPhrase);

  Future<Result<void, Object>> clearIdentity();
}

class IdentityRepository implements IIdentityRepository {
  final IUserIdentityService _userIdentityService;
  final IKeysStorageService _keysStorageService;

  IdentityRepository(this._userIdentityService, this._keysStorageService);

  @override
  Future<Result<void, Object>> markPhraseAsStored() async {
    try {
      await _keysStorageService.markPhraseAsStored();
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to mark phrase as stored',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Result<bool, Object> isPhraseStored() {
    try {
      final isStored = _keysStorageService.isPhraseStored();
      return Success(isStored);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to check if phrase is stored',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<UserIdentity, Object>> restoreIdentity(
    String recoveryPhrase,
  ) async {
    try {
      final userIdentity = await _userIdentityService.restoreIdentityFromPhrase(
        recoveryPhrase,
      );
      await _keysStorageService.saveKeyPair(
        privateKey: userIdentity.privateKeyBase64,
        publicKey: userIdentity.publicKeyBase64,
      );
      return Success(userIdentity);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to restore identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<UserIdentity, Object>> generateIdentity() async {
    try {
      final userIdentity = await _userIdentityService.generateNewIdentity();
      await _keysStorageService.saveKeyPair(
        privateKey: userIdentity.privateKeyBase64,
        publicKey: userIdentity.publicKeyBase64,
      );
      return Success(userIdentity);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error generating identity',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  Future<AppKeyPair?> _getIdentityFromStorage() async {
    final privateKey = await _keysStorageService.getPrivateKey();
    final publicKey = _keysStorageService.getPublicKey();
    if (privateKey != null && publicKey != null) {
      return AppKeyPair.fromBase64(
        privateKeyBase64: privateKey,
        publicKeyBase64: publicKey,
      );
    }
    return null;
  }

  @override
  Future<Result<AppKeyPair?, Object>> getIdentity() async {
    try {
      final keyPair = await _getIdentityFromStorage();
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
