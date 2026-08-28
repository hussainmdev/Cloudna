import 'package:cloudna/core/providers/keys_box_provider.dart';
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
  Future<void> saveKeyPair({
    required String privateKey,
    required String publicKey,
  });

  Future<void> markPhraseAsStored();

  bool isPhraseStored();

  Future<String?> getPrivateKey();

  String? getPublicKey();

  Future<void> clearAll();
}

class KeysStorageService implements IKeysStorageService {
  final FlutterSecureStorage _secureStorage;
  final Box _hiveBox;

  const KeysStorageService(this._secureStorage, this._hiveBox);

  static const String _privateKeyStorageKey = 'private_key';
  static const String _publicKeyStorageKey = 'public_key';
  static const String _didStorePhraseKey = 'did_store_phrase';

  @override
  Future<void> markPhraseAsStored() async {
    await _hiveBox.put(_didStorePhraseKey, true);
  }

  @override
  bool isPhraseStored() {
    return _hiveBox.get(_didStorePhraseKey) as bool? ?? false;
  }

  @override
  Future<void> saveKeyPair({
    required String privateKey,
    required String publicKey,
  }) async {
    await _secureStorage.write(key: _privateKeyStorageKey, value: privateKey);
    try {
      await _hiveBox.put(_publicKeyStorageKey, publicKey);
      await _hiveBox.put(_didStorePhraseKey, false);
    } catch (e) {
      await _secureStorage.delete(key: _privateKeyStorageKey);
      print(e.toString());
      rethrow;
    }
  }

  @override
  Future<String?> getPrivateKey() async {
    return await _secureStorage.read(key: _privateKeyStorageKey);
  }

  @override
  String? getPublicKey() {
    try {
      final publicKey = _hiveBox.get(_publicKeyStorageKey) as String?;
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
