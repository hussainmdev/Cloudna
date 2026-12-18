import 'dart:typed_data';
import 'package:cloudna/core/crypto/models/app_key_pair.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cryptography/cryptography.dart';

part 'space_key_crypto.g.dart';

@riverpod
ISpaceKeyCrypto spaceKeyCrypto(Ref ref) {
  return SpaceKeyCrypto();
}

abstract class ISpaceKeyCrypto {
  Future<Uint8List> wrapSpaceKey({
    required Uint8List spaceKey,
    required Uint8List peerPublicKey,
  });

  Future<Uint8List> unwrapSpaceKey({
    required Uint8List wrappedSpaceKey,
    required AppKeyPair localKeyPair,
  });

  Future<Uint8List> generateSpaceKey({
    required AppKeyPair localKeyPair,
    required Uint8List peerPublicKey,
  });
}

class SpaceKeyCrypto implements ISpaceKeyCrypto {
  final AesGcm _cipher;
  final X25519 _x25519;

  SpaceKeyCrypto()
    : _cipher = AesGcm.with256bits(),
      _x25519 = X25519();

  @override
  Future<Uint8List> generateSpaceKey({
    required AppKeyPair localKeyPair,
    required Uint8List peerPublicKey,
  }) async {
    final keyPair = SimpleKeyPairData(
      localKeyPair.privateKey,
      publicKey: SimplePublicKey(
        localKeyPair.publicKey,
        type: KeyPairType.x25519,
      ),
      type: KeyPairType.x25519,
    );
    final sharedSecret = await _deriveSharedSecret(
      localKeyPair: keyPair,
      remotePublicKeyBytes: peerPublicKey,
    );
    final spaceKey = await sharedSecret.extractBytes();
    return Uint8List.fromList(spaceKey);
  }

  Future<SecretKey> _deriveSharedSecret({
    required SimpleKeyPair localKeyPair,
    required Uint8List remotePublicKeyBytes,
  }) async {
    final remotePublicKey = SimplePublicKey(
      remotePublicKeyBytes,
      type: KeyPairType.x25519,
    );
    return await _x25519.sharedSecretKey(
      keyPair: localKeyPair,
      remotePublicKey: remotePublicKey,
    );
  }

  @override
  Future<Uint8List> wrapSpaceKey({
    required Uint8List spaceKey,
    required Uint8List peerPublicKey,
  }) async {
    final ephemeralKeyPair = await _x25519.newKeyPair();
    final ephemeralPublicKey = await ephemeralKeyPair.extractPublicKey();
    final sharedSecret = await _deriveSharedSecret(
      localKeyPair: ephemeralKeyPair,
      remotePublicKeyBytes: peerPublicKey,
    );
    final secretBox = await _cipher.encrypt(spaceKey, secretKey: sharedSecret);
    return Uint8List.fromList([
      ...ephemeralPublicKey.bytes,
      ...secretBox.nonce,
      ...secretBox.cipherText,
      ...secretBox.mac.bytes,
    ]);
  }

  @override
  Future<Uint8List> unwrapSpaceKey({
    required Uint8List wrappedSpaceKey,
    required AppKeyPair localKeyPair,
  }) async {
    final ephemeralPublicKeyBytes = wrappedSpaceKey.sublist(0, 32);
    final nonce = wrappedSpaceKey.sublist(32, 44);
    final cipherText = wrappedSpaceKey.sublist(44, wrappedSpaceKey.length - 16);
    final macBytes = wrappedSpaceKey.sublist(wrappedSpaceKey.length - 16);
    final keyPair = SimpleKeyPairData(
      localKeyPair.privateKey,
      publicKey: SimplePublicKey(
        localKeyPair.publicKey,
        type: KeyPairType.x25519,
      ),
      type: KeyPairType.x25519,
    );
    final sharedSecret = await _deriveSharedSecret(
      localKeyPair: keyPair,
      remotePublicKeyBytes: ephemeralPublicKeyBytes,
    );
    final secretBox = SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes));
    final decryptedBytes = await _cipher.decrypt(
      secretBox,
      secretKey: sharedSecret,
    );
    return Uint8List.fromList(decryptedBytes);
  }
}
