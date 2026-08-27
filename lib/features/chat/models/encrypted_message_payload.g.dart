// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'encrypted_message_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EncryptedMessagePayload _$EncryptedMessagePayloadFromJson(
  Map<String, dynamic> json,
) => _EncryptedMessagePayload(
  version: (json['version'] as num?)?.toInt() ?? 1,
  id: json['id'] as String,
  ciphertext: json['ciphertext'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$EncryptedMessagePayloadToJson(
  _EncryptedMessagePayload instance,
) => <String, dynamic>{
  'version': instance.version,
  'id': instance.id,
  'ciphertext': instance.ciphertext,
  'created_at': instance.createdAt.toIso8601String(),
};
