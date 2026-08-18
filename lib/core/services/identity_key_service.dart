import 'dart:isolate';
import 'dart:typed_data';

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:cryptography/cryptography.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/models/app_key_pair.dart';

part 'identity_key_service.g.dart';

@riverpod
IIdentityKeyService identityKeyService(Ref ref) {
  return IdentityKeyService();
}

abstract class IIdentityKeyService {
  Future<Result<AppKeyPair, Object>> generateKeyPairFromPhrase(String phrase);

  String generateMnemonic();
}

class IdentityKeyService implements IIdentityKeyService {
  IdentityKeyService({X25519? algorithm}) : _algorithm = algorithm ?? X25519();
  final X25519 _algorithm;

  @override
  String generateMnemonic() {
    return Mnemonic.generate(
      Language.english,
      length: MnemonicLength.words12,
    ).sentence;
  }

  Mnemonic _generateMnemonicFromPhrase(String words) {
    final cleanWords = words.trim().replaceAll(RegExp(r'\s+'), ' ');
    return Mnemonic.fromSentence(cleanWords, Language.english);
  }

  Future<AppKeyPair> _deriveKeyPairWorker(String phrase) async {
    final mnemonic = _generateMnemonicFromPhrase(phrase);
    final seed512 = mnemonic.seed;
    final seed256 = seed512.sublist(0, 32);
    final keyPair = await _algorithm.newKeyPairFromSeed(seed256);
    final publicKey = Uint8List.fromList(
      (await keyPair.extractPublicKey()).bytes,
    );
    final privateKey = Uint8List.fromList(
      await keyPair.extractPrivateKeyBytes(),
    );
    return AppKeyPair(publicKey: publicKey, privateKey: privateKey);
  }

  @override
  Future<Result<AppKeyPair, Object>> generateKeyPairFromPhrase(
    String phrase,
  ) async {
    try {
      final keyPair = await Isolate.run(() => _deriveKeyPairWorker(phrase));
      return Success(keyPair);
    } catch (e) {
      AppLogger.error('Error generating key pair from phrase', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }
}
