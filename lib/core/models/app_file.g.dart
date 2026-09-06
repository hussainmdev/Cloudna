// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppFile _$AppFileFromJson(Map<String, dynamic> json) => _AppFile(
  id: json['id'] as String,
  name: json['name'] as String,
  size: (json['size'] as num?)?.toInt(),
  mimeType: json['mime_type'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  cloudPath: json['cloud_path'] as String? ?? '/',
  blurHash: json['blur_hash'] as String?,
  width: (json['width'] as num?)?.toInt(),
  height: (json['height'] as num?)?.toInt(),
);

Map<String, dynamic> _$AppFileToJson(_AppFile instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'size': instance.size,
  'mime_type': instance.mimeType,
  'created_at': instance.createdAt.toIso8601String(),
  'cloud_path': instance.cloudPath,
  'blur_hash': instance.blurHash,
  'width': instance.width,
  'height': instance.height,
};
