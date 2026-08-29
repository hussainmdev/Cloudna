// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: json['id'] as String,
  text: json['text'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  isMine: json['isMine'] as bool,
  lastEditedAt: json['lastEditedAt'] == null
      ? null
      : DateTime.parse(json['lastEditedAt'] as String),
  isSending: json['isSending'] as bool? ?? false,
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'timestamp': instance.timestamp.toIso8601String(),
  'isMine': instance.isMine,
  'lastEditedAt': instance.lastEditedAt?.toIso8601String(),
  'isSending': instance.isSending,
};
