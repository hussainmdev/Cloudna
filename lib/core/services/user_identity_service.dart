import 'dart:convert';
import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:crypto/crypto.dart' as crypto;

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/models/user_identity.dart';
import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_identity_service.g.dart';

@riverpod
IUserIdentityService userIdentityService(Ref ref) {
  return UserIdentityService();
}

abstract class IUserIdentityService {
  Future<UserIdentity> generateNewIdentity();

  Future<AppKeyPair> generateKeyPairFromPhrase(String phrase);

  Future<UserIdentity> restoreIdentityFromPhrase(String phrase);
}

class UserIdentityService implements IUserIdentityService {
  UserIdentityService({X25519? algorithm}) : _algorithm = algorithm ?? X25519();
  final X25519 _algorithm;

  Mnemonic _generateMnemonicFromPhrase(String words) {
    print(words);
    final cleanWords = words.trim().replaceAll(RegExp(r'\s+'), ' ');
    print(cleanWords);
    return Mnemonic.fromSentence(words, Language.english);
  }
  @override


  @override
  Future<UserIdentity> generateNewIdentity() async {
    final mnemonic = Mnemonic.generate(Language.english, length: .words12);
    return await compute(_deriveIdentityFromPhrase, mnemonic.sentence);
  }

  @override
  Future<UserIdentity> restoreIdentityFromPhrase(String phrase) async {
    return await compute(_deriveIdentityFromPhrase, phrase);
  }

  @override
  Future<AppKeyPair> generateKeyPairFromPhrase(String phrase) async{
    final mnemonic = _generateMnemonicFromPhrase(phrase);
    final seed = mnemonic.seed.sublist(0, 32);
    final keyPair = await _newKeyPairFromSeed(Uint8List.fromList(seed));
    final publicKey = Uint8List.fromList((await keyPair.extractPublicKey()).bytes);
    final publicPrivateKey = Uint8List.fromList(await keyPair.extractPrivateKeyBytes());
    return AppKeyPair(
      publicKey: publicKey,
      privateKey: publicPrivateKey,
    );
  }
  Future<SimpleKeyPair> _newKeyPairFromSeed(Uint8List seed) async {
    final encryptionKeySeed = _deriveSubKeyBytes(
      seed,
      'cloudna:x25519:encryption',
    );
    final encryptionKeyPair = await _algorithm.newKeyPairFromSeed(
      encryptionKeySeed,
    );
    return encryptionKeyPair;
  }
  Future<UserIdentity> _deriveIdentityFromPhrase(String phrase) async{
    final mnemonic = _generateMnemonicFromPhrase(phrase);
    final seed = mnemonic.seed.sublist(0, 32);
    final supabasePassword = _generateSubKeyBase64(
      seed,
      'cloudna:supabase:auth',
    );
    final encryptionKeyPair = await _newKeyPairFromSeed(Uint8List.fromList(seed));
    final publicKeyBytes = Uint8List.fromList(
      (await encryptionKeyPair.extractPublicKey()).bytes,
    );
    final privateKeyBytes = Uint8List.fromList(
      await encryptionKeyPair.extractPrivateKeyBytes(),
    );
    final publicKeyBase64 = base64UrlEncode(publicKeyBytes);
    final privateKeyBase64 = base64UrlEncode(privateKeyBytes);
    final crockfordId = _generateCrockfordId(publicKeyBytes);
    return UserIdentity(
      phrase: mnemonic.sentence,
      userTag: crockfordId,
      generatedPassword: supabasePassword,
      publicKeyBase64: publicKeyBase64,
      privateKeyBase64: privateKeyBase64,
    );
  }
  String _generateSubKeyBase64(List<int> seed, String label) {
    final hashBytes = _deriveSubKeyBytes(seed, label);
    return base64UrlEncode(hashBytes);
  }

  Uint8List _deriveSubKeyBytes(List<int> seed, String label) {
    final labelBytes = utf8.encode(label);
    final hmac = crypto.Hmac(sha256, seed);
    final hash = hmac.convert(labelBytes);
    return Uint8List.fromList(hash.bytes);
  }

  String _generateCrockfordId(Uint8List seed) {
    const String alphabet = '0123456789ABCDEFGHJKMMNPQRSTVWXYZ';
    final hash = sha256.convert(seed).bytes;
    // five bytes = 40 bits, which is enough for 8 characters in base32 (5 bits per character)
    final slice = hash.sublist(0, 5);
    var buffer = 0;
    var bitsLeft = 0;
    final result = StringBuffer();
    for (final byte in slice) {
      // 0xFF is used to ensure that the byte is treated as an unsigned value
      buffer = (buffer << 8) | (byte & 0xFF);
      bitsLeft += 8;
      while (bitsLeft >= 5) {
        bitsLeft -= 5;
        // 0x1F is used to keep only the last 5 bits of the buffer, which results in a value between 0 and 31
        final index = (buffer >> bitsLeft) & 0x1F;
        result.write(alphabet[index]);
      }
    }
    return result.toString();
  }
}
