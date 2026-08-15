import 'dart:convert';
import 'dart:typed_data';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:cryptography/cryptography.dart';

part 'crypto_service.g.dart';

@riverpod
CryptoService cryptoService(Ref ref) {
  return CryptoService();
}

class CryptoService {
  final AesGcm _aesGcm;

  CryptoService({AesGcm? aesGcm}) : _aesGcm = aesGcm ?? AesGcm.with256bits();

  Future<String> encryptBytes({
    required Uint8List bytes,
    required SecretKey secretKey,
  }) async {
    final SecretBox secretBox = await _aesGcm.encrypt(
      bytes,
      secretKey: secretKey,
    );
    final combined = Uint8List.fromList([
      ...secretBox.nonce,
      ...secretBox.mac.bytes,
      ...secretBox.cipherText,
    ]);
    return base64Encode(combined);
  }

  Future<Uint8List?> decryptBytes({
    required String encryptedData,
    required SecretKey secretKey,
  }) async {
    try {
      final combined = base64Decode(encryptedData);
      if (combined.length < 28) {
        null;
      }
      final nonce = combined.sublist(0, 12);
      final macBytes = combined.sublist(12, 28);
      final cipherText = combined.sublist(28);
      final secretBox = SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes));
      return Uint8List.fromList(
        await _aesGcm.decrypt(secretBox, secretKey: secretKey),
      );
    } catch (_) {
      return null;
    }
  }
}
