import 'package:cloudna/core/providers/keys_box_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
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

  Future<String?> getPrivateKey();

  String? getPublicKey();


  Future<void> clearAll();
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
    await _secureStorage.write(key: _privateKeyStorageKey, value: privateKey);
    try {
      await _hiveBox.put(_publicKeyStorageKey, publicKey);
    } catch (e) {
      await _secureStorage.delete(key: _privateKeyStorageKey);
      rethrow;
    }
    return Success(null);
  }

  @override
  Future<String?> getPrivateKey() async {
    return await _secureStorage.read(key: _privateKeyStorageKey);
  }

  @override
  String? getPublicKey() {
    try {
      final publicKey = _hiveBox.get(_publicKeyStorageKey);
      return publicKey;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearAll() async {
    await Future.wait([
      _secureStorage.delete(key: _privateKeyStorageKey),
      _hiveBox.delete(_publicKeyStorageKey),
    ]);
  }
}
