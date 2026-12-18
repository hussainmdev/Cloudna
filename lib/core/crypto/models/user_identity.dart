import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_identity.freezed.dart';

@freezed
abstract class UserIdentity with _$UserIdentity {
  const UserIdentity._();
  const factory UserIdentity({
    required String phrase,
    required String userTag,
    required String generatedPassword,
    required String publicKeyBase64,
    required String privateKeyBase64,
  }) = _UserIdentity;
}
