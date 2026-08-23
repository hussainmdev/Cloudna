import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/services/user_identity_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'verify_phrase_use_case.g.dart';


@riverpod
VerifyPhraseUseCase verifyPhraseUseCase(Ref ref) {
  final identityService = ref.watch(userIdentityServiceProvider);
  final publicKeyBase64 = ref.watch(supabaseAuthServiceProvider).publicKeyBase64;
  return VerifyPhraseUseCase(identityService, publicKeyBase64);
}


class VerifyPhraseUseCase {
  final IUserIdentityService _identityService;
  final String? _publicKeyBase64;
  const VerifyPhraseUseCase(this._identityService, this._publicKeyBase64);

  Future<Result<bool, Object>> call(String phrase) async {
    try {
      final keyPair = await _identityService.generateKeyPairFromPhrase(phrase);
      print('Generated public key: ${keyPair.publicKeyBase64}');
      print('Expected public key: $_publicKeyBase64');
      print(keyPair.publicKeyBase64 == _publicKeyBase64);
      final Success<bool, Object> result = Success(keyPair.publicKeyBase64 == _publicKeyBase64);
      print(result.data);
      return result;
    } catch (e) {
      return Failure(e);
    }
  }
}