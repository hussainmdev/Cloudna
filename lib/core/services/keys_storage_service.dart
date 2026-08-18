import 'package:cloudna/core/providers/keys_box_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'keys_storage_service.g.dart';

@riverpod
IKeysStorageService keysStorageService(Ref ref) {
  final secureStorage = const FlutterSecureStorage();
  final keysBox = ref.watch(keysBoxProvider);
  return KeysStorageService(secureStorage, keysBox);
}

abstract class IKeysStorageService {
  Future<Result<void, Object>> saveKeyPair({
    required String privateKey,
    required String publicKey,
  });

  Future<Result<String?, Object>> getPrivateKey();

  Result<String?, Object> getPublicKey();

  Future<Result<void, Object>> clearAll();
}

class KeysStorageService implements IKeysStorageService {
  final FlutterSecureStorage _secureStorage;
  final Box<String> _hiveBox;

  const KeysStorageService(this._secureStorage, this._hiveBox);

  static const String _privateKeyStorageKey = 'private_key';
  static const String _publicKeyStorageKey = 'public_key';

  @override
  Future<Result<void, Object>> saveKeyPair({
    required String privateKey,
    required String publicKey,
  }) async {
    try {
      await _secureStorage.write(key: _privateKeyStorageKey, value: privateKey);
      try {
        await _hiveBox.put(_publicKeyStorageKey, publicKey);
      } catch (e) {
        await _secureStorage.delete(key: _privateKeyStorageKey);
        rethrow;
      }
      return Success(null);
    } catch (e) {
      AppLogger.error('Error storing key pair', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<String?, Object>> getPrivateKey() async {
    try {
      final privateKey = await _secureStorage.read(key: _privateKeyStorageKey);
      return Success(privateKey);
    } catch (e) {
      AppLogger.error('Error retrieving private key', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Result<String?, Object> getPublicKey() {
    try {
      final publicKey = _hiveBox.get(_publicKeyStorageKey);
      return Success(publicKey);
    } catch (e) {
      AppLogger.error('Error retrieving public key', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> clearAll() async {
    try {
      await Future.wait([
        _secureStorage.delete(key: _privateKeyStorageKey),
        _hiveBox.delete(_publicKeyStorageKey),
      ]);
      return Success(null);
    } catch (e) {
      AppLogger.error('Error clearing keys storage', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }
}
