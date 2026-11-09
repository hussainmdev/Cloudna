// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'encrypted_message_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EncryptedMessagePayload _$EncryptedMessagePayloadFromJson(
  Map<String, dynamic> json,
) => _EncryptedMessagePayload(
  id: json['id'] as String,
  ciphertext: json['ciphertext'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  lastEditedAt: json['last_edited_at'] == null
      ? null
      : DateTime.parse(json['last_edited_at'] as String),
  attachmentId: json['attachment_id'] as String?,
  repliedToId: json['replied_to_id'] as String?,
);

Map<String, dynamic> _$EncryptedMessagePayloadToJson(
  _EncryptedMessagePayload instance,
) => <String, dynamic>{
  'id': instance.id,
  'ciphertext': instance.ciphertext,
  'created_at': instance.createdAt.toIso8601String(),
  'last_edited_at': instance.lastEditedAt?.toIso8601String(),
  'attachment_id': instance.attachmentId,
  'replied_to_id': instance.repliedToId,
};
