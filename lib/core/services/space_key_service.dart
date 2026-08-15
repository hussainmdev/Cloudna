import 'dart:convert';
import 'dart:typed_data';

import 'package:cloudna/core/services/crypto_service.dart';
import 'package:cryptography/cryptography.dart';

class SpaceKeyService {
  final CryptoService _cryptoService;
  final X25519 _x25519;
  final AesGcm _aesGcm;

  SpaceKeyService({CryptoService? cryptoService, X25519? x25519, AesGcm? aesGcm})
    : _cryptoService = cryptoService ?? CryptoService(),
      _x25519 = x25519 ?? X25519(),
      _aesGcm = aesGcm ?? AesGcm.with256bits();

  Future<SecretKey> generateSpaceKey() async {
    return await _aesGcm.newSecretKey();
  }
  Future<SecretKey> _deriveSharedSecret({
    required SimpleKeyPair localKeyPair,
    required String remotePublicKeyBase64,
  }) async {
    final remotePublicKeyBytes = base64Decode(remotePublicKeyBase64);
    final remotePublicKey = SimplePublicKey(
      remotePublicKeyBytes,
      type: KeyPairType.x25519,
    );
    return await _x25519.sharedSecretKey(
      keyPair: localKeyPair,
      remotePublicKey: remotePublicKey,
    );
  }

  Future<String> wrapSpaceKey({
    required SecretKey masterKey,
    required SimpleKeyPair localKeyPair,
    required String peerPublicKeyBase64,
  }) async {
    final sharedSecret = await _deriveSharedSecret(
      localKeyPair: localKeyPair,
      remotePublicKeyBase64: peerPublicKeyBase64,
    );
    final masterKeyBytes = await masterKey.extractBytes();
    return _cryptoService.encryptBytes(
      bytes: Uint8List.fromList(masterKeyBytes),
      secretKey: sharedSecret,
    );
  }

  Future<SecretKey?> unwrapSpaceKey({
    required String wrappedSpaceKeyBase64,
    required SimpleKeyPair localKeyPair,
    required String peerPublicKeyBase64,
  }) async {
    final sharedSecret = await _deriveSharedSecret(
      localKeyPair: localKeyPair,
      remotePublicKeyBase64: peerPublicKeyBase64,
    );
    final rawBytes = await _cryptoService.decryptBytes(
      encryptedData: wrappedSpaceKeyBase64,
      secretKey: sharedSecret,
    );
    if (rawBytes == null) return null;
    return SecretKey(rawBytes);
  }
}
