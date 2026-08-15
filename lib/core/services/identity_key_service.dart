import 'dart:convert';

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloudna/core/utils/app_logger.dart';

part 'identity_key_service.g.dart';

@riverpod
IdentityKeyService identityKeyService(Ref ref) {
  final storage = FlutterSecureStorage();
  return IdentityKeyService(storage);
}

class IdentityKeyService {
  IdentityKeyService(this._storage, {X25519? algorithm})
    : _algorithm = algorithm ?? X25519();
  final X25519 _algorithm;
  final FlutterSecureStorage _storage;
  static const String _storageKey = 'cloudna_identity_key_pair_seed';

  Mnemonic generateMnemonic() {
    return Mnemonic.generate(Language.english, length: MnemonicLength.words12);
  }

  Result<Mnemonic, Object> generateMnemonicFromSentence(String words) {
    final cleanWords = words.trim().replaceAll(RegExp(r'\s+'), ' ');
    try {
      final mnemonic = Mnemonic.fromSentence(cleanWords, Language.english);
      return Success(mnemonic);
    } catch (e) {
      AppLogger.error('Error generating mnemonic from sentence', error: e);
      return Failure(e);
    }
  }

  Future<SimpleKeyPair> generateAndStoreKeyPairFromMnemonic(
    Mnemonic mnemonic,
  ) async {
    final seed512 = mnemonic.seed;
    final seed256 = seed512.sublist(0, 32);
    final keyPair = await _algorithm.newKeyPairFromSeed(seed256);
    await _storage.write(key: _storageKey, value: base64Encode(seed256));
    return keyPair;
  }

  Future<SimpleKeyPair?> getStoredKeyPair() async {
    final seedBase64 = await _storage.read(key: _storageKey);
    if (seedBase64 == null || seedBase64.isEmpty) {
      return null;
    }
    final seed = base64Decode(seedBase64);
    return await _algorithm.newKeyPairFromSeed(seed);
  }

  Future<String> get exportPublicKeyBase64 async {
    final keyPair = await getStoredKeyPair();
    if (keyPair != null) {
      final publicKey = await keyPair.extractPublicKey();
      return base64Encode(publicKey.bytes);
    }
    final mnemonic = generateMnemonic();
    final newKeyPair = await generateAndStoreKeyPairFromMnemonic(mnemonic);
    final publicKey = await newKeyPair.extractPublicKey();
    return base64Encode(publicKey.bytes);
  }
}
