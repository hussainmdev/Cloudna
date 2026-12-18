import 'dart:convert';

import 'package:cloudna/core/crypto/models/app_key_pair.dart';
import 'package:cloudna/core/identity/keys_storage_service.dart';
import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/crypto/space_key_crypto.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'space_key_repo.g.dart';

@riverpod
ISpaceKeyRepo spaceKeyRepo(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  final spaceKeyCrypto = ref.watch(spaceKeyCryptoProvider);
  final keysStorageService = ref.watch(keysStorageServiceProvider);
  return SpaceKeyRepo(client, spaceKeyCrypto, keysStorageService);
}

abstract class ISpaceKeyRepo {
  Stream<SpaceState?> watchEncryptedSpaceKey({required String userId});
}

class SpaceKeyRepo implements ISpaceKeyRepo {
  final SupabaseClient _client;
  final ISpaceKeyCrypto _spaceKeyCrypto;
  final IKeysStorageService _keysStorageService;

  const SpaceKeyRepo(
    this._client,
    this._spaceKeyCrypto,
    this._keysStorageService,
  );

  @override
  Stream<SpaceState?> watchEncryptedSpaceKey({required String userId}) async* {
    await for (final spaceState in _watchActiveSpace(userId: userId)) {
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
      final decryptedSpaceKey = await _spaceKeyCrypto.unwrapSpaceKey(
        wrappedSpaceKey: base64Decode(encryptedSpaceKeyBase64),
        localKeyPair: localKeyPair,
      );

      yield SpaceState(spaceKey: decryptedSpaceKey, spaceId: spaceId);
    }
  }

  Stream<(String encryptedSpaceKey, String spaceId)?> _watchActiveSpace({
    required String userId,
  }) {
    return _client
        .from('space_members')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .map((row) {
          if (row.isEmpty) {
            return null;
          }
          final key = row.first['encrypted_space_key'] as String?;
          final spaceId = row.first['space_id'] as String?;
          if (key == null || spaceId == null) return null;
          return (key, spaceId);
        });
  }
}
