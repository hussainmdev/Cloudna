import 'dart:convert';

import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/space/services/space_key_service.dart';
import 'package:cloudna/core/space/services/space_service.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'send_pairing_request_use_case.g.dart';

@riverpod
SendPairingRequestUseCase sendPairingRequestUseCase(Ref ref) {
  final spaceService = ref.watch(spaceServiceProvider);
  final spaceKeyService = ref.watch(spaceKeyServiceProvider);
  final identityRepository = ref.watch(identityRepositoryProvider);
  return SendPairingRequestUseCase(spaceService, spaceKeyService, identityRepository);
}

class SendPairingRequestUseCase {
  final ISpaceService _spaceService;
  final ISpaceKeyService _spaceKeyService;
  final IIdentityRepository _identityRepository;

  const SendPairingRequestUseCase(
    this._spaceService,
    this._spaceKeyService,
    this._identityRepository,
  );

  Future<Result<void, Object>> call({required String targetTag}) async {
    try {
      final targetData = await _spaceService.getTargetByTag(targetTag);
      if (targetData == null) {
        AppLogger.error('Target not found for tag');
        return Failure('Target not found for tag');
      }
      final (targetId, targetPublicKeyBase64) = targetData;
      final targetPublicKey = base64Decode(targetPublicKeyBase64);
      final keyPairResult = await _identityRepository.getIdentity();
      if (keyPairResult is Failure<AppKeyPair, Object>) {
        AppLogger.error('Failed to get identity', error: keyPairResult.error);
        return Failure(keyPairResult.error);
      }
      final keyPair = (keyPairResult as Success<AppKeyPair?, Object>).data;
      if (keyPair == null) {
        AppLogger.error('Identity not found');
        return Failure('Identity not found');
      }
      final sharedSpaceKey = await _spaceKeyService.generateSpaceKey(
        localKeyPair: keyPair,
        peerPublicKey: targetPublicKey,
      );

      // wrap space key for current user
      final wrappedSpaceKey = await _spaceKeyService.wrapSpaceKey(
        spaceKey: sharedSpaceKey,
        peerPublicKey: keyPair.publicKey,
      );
      await _spaceService.sendPairingRequest(
        targetId: targetId,
        encryptedSpaceKey: base64Encode(wrappedSpaceKey),
      );
      return Success(null);
    } catch (e) {
      AppLogger.error('Error sending pairing request', error: e);
      return Failure(ErrorMapper.map(e));
    }
  }
}
