import 'package:freezed_annotation/freezed_annotation.dart';


part 'encrypted_message_payload.freezed.dart';
part 'encrypted_message_payload.g.dart';


@freezed
abstract class EncryptedMessagePayload with _$EncryptedMessagePayload {
  const EncryptedMessagePayload._();

  const factory EncryptedMessagePayload({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'ciphertext') required String ciphertext,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,
    @JsonKey(name: 'attachment_id') String? attachmentId,
    @JsonKey(name: 'replied_to_id') String? repliedToId,
  }) = _EncryptedMessagePayload;

  factory EncryptedMessagePayload.fromJson(Map<String, dynamic> json) =>
      _$EncryptedMessagePayloadFromJson(json);
}
