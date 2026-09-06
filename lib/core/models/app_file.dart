
import 'package:cloudna/core/models/app_file_type.dart';
import 'package:cross_file/cross_file.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mime/mime.dart';
import 'package:uuid/uuid.dart';

part 'app_file.freezed.dart';
part 'app_file.g.dart';

@freezed
abstract class AppFile with _$AppFile {
  const AppFile._();

  const factory AppFile({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'size') int? size,
    @JsonKey(name: 'mime_type') required String mimeType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @Default('/') @JsonKey(name: 'cloud_path') String cloudPath,
    @JsonKey(includeFromJson: false, includeToJson: false) String? localPath,
    @JsonKey(name: 'blur_hash') String? blurHash,
    @JsonKey(name: 'width') int? width,
    @JsonKey(name: 'height') int? height
  }) = _AppFile;


  factory AppFile.fromJson(Map<String, dynamic> json) => _$AppFileFromJson(json);


  AppFileType get type => AppFileType.fromMimeType(mimeType);

  factory AppFile.fromFileAsync(XFile file, {String? cloudPath}){
    const uuid = Uuid();
    final id = uuid.v4();
    print('id: $id');
    final name = file.name;
    print('name: $name');
    var mimeType =
        lookupMimeType(name) ??
        'application/octet-stream';
    print('mimeType: $mimeType');

    // compression converts all images to webp
    mimeType = mimeType.startsWith('image/') ? 'image/webp' : mimeType;
    print('type: $mimeType');
    return AppFile(
      id: id,
      name: name,
      localPath: file.path,
      mimeType: mimeType,
      cloudPath: cloudPath ?? '/',
      createdAt: DateTime.now().toUtc(),
    );
  }
}
