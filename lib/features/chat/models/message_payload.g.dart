// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessagePayload _$MessagePayloadFromJson(Map<String, dynamic> json) =>
    _MessagePayload(
      version: (json['version'] as num?)?.toInt() ?? 1,
      id: json['id'] as String,
      text: json['text'] as String,
      senderId: json['sender_id'] as String,
      clientTimestamp: DateTime.parse(json['client_timestamp'] as String),
    );

Map<String, dynamic> _$MessagePayloadToJson(_MessagePayload instance) =>
    <String, dynamic>{
      'version': instance.version,
      'id': instance.id,
      'text': instance.text,
      'sender_id': instance.senderId,
      'client_timestamp': instance.clientTimestamp.toIso8601String(),
    };
