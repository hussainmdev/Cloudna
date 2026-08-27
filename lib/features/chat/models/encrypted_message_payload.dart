import 'package:freezed_annotation/freezed_annotation.dart';


part 'encrypted_message_payload.freezed.dart';
part 'encrypted_message_payload.g.dart';


@freezed
abstract class EncryptedMessagePayload with _$EncryptedMessagePayload {
  const EncryptedMessagePayload._();

  const factory EncryptedMessagePayload({
    @Default(1) int version,
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'ciphertext') required String ciphertext,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _EncryptedMessagePayload;

  factory EncryptedMessagePayload.fromJson(Map<String, dynamic> json) =>
      _$EncryptedMessagePayloadFromJson(json);
}