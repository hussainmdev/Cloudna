import 'dart:convert';
import 'dart:typed_data';

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/models/app_key_pair.dart';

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

  String generateMnemonic() {
    return Mnemonic.generate(Language.english, length: MnemonicLength.words12).sentence;
  }

  Mnemonic _generateMnemonicFromPhrase(String words) {
    final cleanWords = words.trim().replaceAll(RegExp(r'\s+'), ' ');
    try {
      final mnemonic = Mnemonic.fromSentence(cleanWords, Language.english);
      return mnemonic;
    } catch (e) {
      AppLogger.error('Error generating mnemonic from sentence', error: e);
      rethrow;
    }
  }

  Future<Result<AppKeyPair, Object>> generateKeyPairFromPhrase(
    String phrase,
  ) async {
    try{
      final mnemonic = _generateMnemonicFromPhrase(phrase);
      final seed512 = mnemonic.seed;
      final seed256 = seed512.sublist(0, 32);
      final keyPair = await _algorithm.newKeyPairFromSeed(seed256);
      final publicKey = Uint8List.fromList((await keyPair.extractPublicKey()).bytes);
      final privateKey = Uint8List.fromList(await keyPair.extractPrivateKeyBytes());
      return Success(AppKeyPair(publicKey: publicKey, privateKey: privateKey));
    } catch (e) {
      AppLogger.error('Error generating key pair from phrase', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }

  Future<AppKeyPair?> exportStoredKeyPair() async {
    final seedBase64 = await _storage.read(key: _storageKey);
    if (seedBase64 == null || seedBase64.isEmpty) {
      return null;
    }
    final seed = base64Decode(seedBase64);
    final keyPair = await _algorithm.newKeyPairFromSeed(seed);
    final publicKey = Uint8List.fromList((await keyPair.extractPublicKey()).bytes);
    final privateKey = Uint8List.fromList(await keyPair.extractPrivateKeyBytes());
    return AppKeyPair(publicKey: publicKey, privateKey: privateKey);
  }

}
