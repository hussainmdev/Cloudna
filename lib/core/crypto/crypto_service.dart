import 'dart:typed_data';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:cryptography/cryptography.dart';

part 'crypto_service.g.dart';

@riverpod
ICryptoService cryptoService(Ref ref) {
  return CryptoService();
}

abstract class ICryptoService {
  Future<Uint8List> encryptBytes({
    required Uint8List bytes,
    required Uint8List secretKeyBytes,
  });

  Future<Uint8List> decryptBytes({
    required Uint8List bytes,
    required Uint8List secretKeyBytes,
  });
}

class CryptoService implements ICryptoService {
  final AesGcm _aesGcm;

  CryptoService({AesGcm? aesGcm}) : _aesGcm = aesGcm ?? AesGcm.with256bits();

  @override
  Future<Uint8List> encryptBytes({
    required Uint8List bytes,
    required Uint8List secretKeyBytes,
  }) async {
    final secretKey = SecretKey(secretKeyBytes);
    final SecretBox secretBox = await _aesGcm.encrypt(
      bytes,
      secretKey: secretKey,
    );
    return Uint8List.fromList([
      ...secretBox.nonce,
      ...secretBox.mac.bytes,
      ...secretBox.cipherText,
    ]);
  }

  @override
  Future<Uint8List> decryptBytes({
    required Uint8List bytes,
    required Uint8List secretKeyBytes,
  }) async {
    final secretKey = SecretKey(secretKeyBytes);
    final nonce = bytes.sublist(0, 12);
    final macBytes = bytes.sublist(12, 28);
    final cipherText = bytes.sublist(28);
    final secretBox = SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes));
    return Uint8List.fromList(
      await _aesGcm.decrypt(secretBox, secretKey: secretKey),
    );
  }
}
