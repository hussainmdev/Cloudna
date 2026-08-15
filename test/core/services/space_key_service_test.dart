import 'dart:convert';

import 'package:cloudna/core/services/space_key_service.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late X25519 x25519;
  late SpaceKeyService spaceKeyService;
  late SimpleKeyPair userAKeyPair;
  late String userAPublicKeyBase64;
  late SimpleKeyPair userBKeyPair;
  late String userBPublicKeyBase64;
  setUp(() async {
    x25519 = X25519();
    spaceKeyService = SpaceKeyService();
    userAKeyPair = await x25519.newKeyPair();
    final userAPubKey = await userAKeyPair.extractPublicKey();
    userAPublicKeyBase64 = base64Encode(userAPubKey.bytes);
    userBKeyPair = await x25519.newKeyPair();
    final userBPubKey = await userBKeyPair.extractPublicKey();
    userBPublicKeyBase64 = base64Encode(userBPubKey.bytes);
  });
  test(
    'User a wraps space key with user b public key and user b unwraps it successfully',
    () async {
      final spaceKey = await spaceKeyService.generateSpaceKey();
      final spaceKeyBytes = await spaceKey.extractBytes();
      // User A wraps the space key with User B's public key
      final wrappedSpaceKey = await spaceKeyService.wrapSpaceKey(
        masterKey: spaceKey,
        localKeyPair: userAKeyPair,
        peerPublicKeyBase64: userBPublicKeyBase64,
      );
      expect(wrappedSpaceKey, isA<String>());
      expect(wrappedSpaceKey, isNotEmpty);

      // User B unwraps the space key with User A's public key
      final unwrappedSpaceKey = await spaceKeyService.unwrapSpaceKey(
        wrappedSpaceKeyBase64: wrappedSpaceKey,
        localKeyPair: userBKeyPair,
        peerPublicKeyBase64: userAPublicKeyBase64,
      );
      expect(unwrappedSpaceKey, isNotNull);
      final unwrappedSpaceKeyBytes = await unwrappedSpaceKey!.extractBytes();
      expect(unwrappedSpaceKeyBytes, equals(spaceKeyBytes));
    },
  );
}
