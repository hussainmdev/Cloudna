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

  Result<bool, Object> isPhraseStored();

  Future<Result<void, Object>> markPhraseAsStored();

  Future<Result<AppKeyPair?, Object>> getIdentity();

  Future<Result<AppKeyPair?, Object>> restoreIdentity(String phrase);

  Future<Result<bool, Object>> checkPhrase(String phrase);

  Future<Result<void, Object>> clearIdentity();
}

class IdentityRepository implements IIdentityRepository {
  final IIdentityKeyService _identityKeyService;
  final IKeysStorageService _keysStorageService;

  IdentityRepository(this._identityKeyService, this._keysStorageService);

  @override
  Future<Result<bool, Object>> checkPhrase(String phrase) async {
    try {
      final keyPairFromStorage = await _getIdentityFromStorage();
      final keyPairFromPhrase = await _identityKeyService
          .generateKeyPairFromPhrase(phrase);
      print('keyPairFromStorage: ${keyPairFromStorage?.privateKeyBase64}');
      print('keyPairFromPhrase: ${keyPairFromPhrase.privateKeyBase64}');
      return Success(
        keyPairFromStorage?.privateKeyBase64 == keyPairFromPhrase.privateKeyBase64,
      );
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error checking phrase',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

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
