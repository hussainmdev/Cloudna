import 'dart:convert';

import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/services/keys_storage_service.dart';
import 'package:cloudna/core/space/services/space_key_service.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'space_key_repo.g.dart';

@riverpod
ISpaceKeyRepo spaceKeyRepo(Ref ref) {
  final spaceKeyService = ref.watch(spaceKeyServiceProvider);
  final keysStorageService = ref.watch(keysStorageServiceProvider);
  return SpaceKeyRepo(spaceKeyService, keysStorageService);
}

abstract class ISpaceKeyRepo {
  Stream<SpaceState?> watchEncryptedSpaceKey({required String userId});
}

class SpaceKeyRepo implements ISpaceKeyRepo {
  final ISpaceKeyService _spaceKeyService;
  final IKeysStorageService _keysStorageService;

  const SpaceKeyRepo(this._spaceKeyService, this._keysStorageService);

  @override
  Stream<SpaceState?> watchEncryptedSpaceKey({required String userId}) async* {
    await for (final spaceState in _spaceKeyService.watchActiveSpace(
      userId: userId,
    )) {
      if (spaceState == null) {
        yield null;
        continue;
      }
      final (encryptedSpaceKeyBase64, spaceId) = spaceState;

      final privateKeyBase64 = await _keysStorageService.getPrivateKey();
      final publicKeyBase64 = _keysStorageService.getPublicKey();
      if (privateKeyBase64 == null || publicKeyBase64 == null) {
        yield null;
        continue;
      }
      final localKeyPair = AppKeyPair(
        privateKey: base64Decode(privateKeyBase64),
        publicKey: base64Decode(publicKeyBase64),
      );
      final decryptedSpaceKey = await _spaceKeyService.unwrapSpaceKey(
        wrappedSpaceKey: base64Decode(encryptedSpaceKeyBase64),
        localKeyPair: localKeyPair,
      );
      print(decryptedSpaceKey);
      
      yield SpaceState(spaceKey: decryptedSpaceKey, spaceId: spaceId);
    }
  }
}
