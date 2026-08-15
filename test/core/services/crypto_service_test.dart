import 'dart:convert';

import 'package:cloudna/core/services/crypto_service.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late CryptoService cryptoService;
  late SecretKey validKey;
  late AesGcm aesGcm;
  setUp(() async{
    cryptoService = CryptoService();
    aesGcm = AesGcm.with256bits();
    validKey = await aesGcm.newSecretKey();
  });
  group('CryptoService', () {
    test('encrypt and decrypt should return original data', () async {
      final data = 'Hello, World!';
      final inputBytes = utf8.encode(data);
      final encryptedData = await cryptoService.encryptBytes(bytes: inputBytes, secretKey: validKey);
      expect(encryptedData, isA<String>());
      expect(encryptedData, isNotEmpty);
      final decryptedData = await cryptoService.decryptBytes(encryptedData: encryptedData, secretKey: validKey);
      expect(decryptedData, isNotNull);
      expect(decryptedData, equals(inputBytes));
    });

    test('decrypt with wrong key should return null', () async {
      final data = 'Hello, World!';
      final inputBytes = utf8.encode(data);
      final encryptedData = await cryptoService.encryptBytes(bytes: inputBytes, secretKey: validKey);
      final wrongKey = await aesGcm.newSecretKey();
      final decryptedData = await cryptoService.decryptBytes(encryptedData: encryptedData, secretKey: wrongKey);
      expect(decryptedData, isNull);
    });

    test('Same input encrypted twice produces different outputs', () async {
      final data = 'Hello, World!';
      final inputBytes = utf8.encode(data);
      final encryptedData1 = await cryptoService.encryptBytes(bytes: inputBytes, secretKey: validKey);
      final encryptedData2 = await cryptoService.encryptBytes(bytes: inputBytes, secretKey: validKey);
      expect(encryptedData1, isNot(equals(encryptedData2)));
    });

    test('returns null on corrupted or short payload', () async {
      final data = 'Hello, World!';
      final inputBytes = utf8.encode(data);
      final encryptedData = await cryptoService.encryptBytes(bytes: inputBytes, secretKey: validKey);
      // Corrupt the encrypted data by removing some characters
      final corruptedData = encryptedData.substring(0, encryptedData.length - 5);
      final decryptedData = await cryptoService.decryptBytes(encryptedData: corruptedData, secretKey: validKey);
      expect(decryptedData, isNull);
      // payload is shorter than header length (12 bytes for nonce + 16 bytes for tag)
      final tooShortBase64 = base64Encode(List<int>.filled(10, 0));
      final shortResult = await cryptoService.decryptBytes(encryptedData: tooShortBase64, secretKey: validKey);
      expect(shortResult, isNull);
      // tampered payload (change a character in the base64 string)
      final tamperedData = encryptedData.substring(0, encryptedData.length - 1) + (encryptedData.endsWith('A') ? 'B' : 'A');
      final tamperedResult = await cryptoService.decryptBytes(encryptedData: tamperedData, secretKey: validKey);
      expect(tamperedResult, isNull);

    });
  });
}