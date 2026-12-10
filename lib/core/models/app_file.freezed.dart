// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppFile {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'name') String get name;@JsonKey(name: 'size') int? get size;@JsonKey(name: 'mime_type') String get mimeType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'cloud_path') String get cloudPath;@JsonKey(includeFromJson: false, includeToJson: false) String? get localPath;@JsonKey(name: 'blur_hash') String? get blurHash;@JsonKey(name: 'width') int? get width;@JsonKey(name: 'height') int? get height;
/// Create a copy of AppFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppFileCopyWith<AppFile> get copyWith => _$AppFileCopyWithImpl<AppFile>(this as AppFile, _$identity);

  /// Serializes this AppFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.cloudPath, _this.cloudPath) || other.cloudPath == _this.cloudPath)&&(identical(other.localPath, _this.localPath) || other.localPath == _this.localPath)&&(identical(other.blurHash, _this.blurHash) || other.blurHash == _this.blurHash)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppFile;
  return Object.hash(runtimeType,_this.id,_this.name,_this.size,_this.mimeType,_this.createdAt,_this.cloudPath,_this.localPath,_this.blurHash,_this.width,_this.height);
}

@override
String toString() {
  final _this = this as AppFile;
  return 'AppFile(id: ${_this.id}, name: ${_this.name}, size: ${_this.size}, mimeType: ${_this.mimeType}, createdAt: ${_this.createdAt}, cloudPath: ${_this.cloudPath}, localPath: ${_this.localPath}, blurHash: ${_this.blurHash}, width: ${_this.width}, height: ${_this.height})';
}


}

/// @nodoc
abstract mixin class $AppFileCopyWith<$Res>  {
  factory $AppFileCopyWith(AppFile value, $Res Function(AppFile) _then) = _$AppFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'name') String name,@JsonKey(name: 'size') int? size,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'cloud_path') String cloudPath,@JsonKey(includeFromJson: false, includeToJson: false) String? localPath,@JsonKey(name: 'blur_hash') String? blurHash,@JsonKey(name: 'width') int? width,@JsonKey(name: 'height') int? height
});




}
/// @nodoc
class _$AppFileCopyWithImpl<$Res>
    implements $AppFileCopyWith<$Res> {
  _$AppFileCopyWithImpl(this._self, this._then);

  final AppFile _self;
  final $Res Function(AppFile) _then;

/// Create a copy of AppFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? size = freezed,Object? mimeType = null,Object? createdAt = null,Object? cloudPath = null,Object? localPath = freezed,Object? blurHash = freezed,Object? width = freezed,Object? height = freezed,}) {
  return _then(AppFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,cloudPath: null == cloudPath ? _self.cloudPath : cloudPath // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppFile].
extension AppFilePatterns on AppFile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppFile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppFile value)  $default,){
final _that = this;
switch (_that) {
case _AppFile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppFile value)?  $default,){
final _that = this;
switch (_that) {
case _AppFile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'size')  int? size, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'cloud_path')  String cloudPath, @JsonKey(includeFromJson: false, includeToJson: false)  String? localPath, @JsonKey(name: 'blur_hash')  String? blurHash, @JsonKey(name: 'width')  int? width, @JsonKey(name: 'height')  int? height)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppFile() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.mimeType,_that.createdAt,_that.cloudPath,_that.localPath,_that.blurHash,_that.width,_that.height);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'size')  int? size, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'cloud_path')  String cloudPath, @JsonKey(includeFromJson: false, includeToJson: false)  String? localPath, @JsonKey(name: 'blur_hash')  String? blurHash, @JsonKey(name: 'width')  int? width, @JsonKey(name: 'height')  int? height)  $default,) {final _that = this;
switch (_that) {
case _AppFile():
return $default(_that.id,_that.name,_that.size,_that.mimeType,_that.createdAt,_that.cloudPath,_that.localPath,_that.blurHash,_that.width,_that.height);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'size')  int? size, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'cloud_path')  String cloudPath, @JsonKey(includeFromJson: false, includeToJson: false)  String? localPath, @JsonKey(name: 'blur_hash')  String? blurHash, @JsonKey(name: 'width')  int? width, @JsonKey(name: 'height')  int? height)?  $default,) {final _that = this;
switch (_that) {
case _AppFile() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.mimeType,_that.createdAt,_that.cloudPath,_that.localPath,_that.blurHash,_that.width,_that.height);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppFile extends AppFile {
  const _AppFile({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'name') required this.name, @JsonKey(name: 'size') this.size, @JsonKey(name: 'mime_type') required this.mimeType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'cloud_path') this.cloudPath = '/', @JsonKey(includeFromJson: false, includeToJson: false) this.localPath, @JsonKey(name: 'blur_hash') this.blurHash, @JsonKey(name: 'width') this.width, @JsonKey(name: 'height') this.height}): super._();
  factory _AppFile.fromJson(Map<String, dynamic> json) => _$AppFileFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'size') final  int? size;
@override@JsonKey(name: 'mime_type') final  String mimeType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'cloud_path') final  String cloudPath;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? localPath;
@override@JsonKey(name: 'blur_hash') final  String? blurHash;
@override@JsonKey(name: 'width') final  int? width;
@override@JsonKey(name: 'height') final  int? height;

/// Create a copy of AppFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppFileCopyWith<_AppFile> get copyWith => __$AppFileCopyWithImpl<_AppFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppFile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.cloudPath, cloudPath) || other.cloudPath == cloudPath)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,size,mimeType,createdAt,cloudPath,localPath,blurHash,width,height);
}

@override
String toString() {
    return 'AppFile(id: $id, name: $name, size: $size, mimeType: $mimeType, createdAt: $createdAt, cloudPath: $cloudPath, localPath: $localPath, blurHash: $blurHash, width: $width, height: $height)';
}


}

/// @nodoc
abstract mixin class _$AppFileCopyWith<$Res> implements $AppFileCopyWith<$Res> {
  factory _$AppFileCopyWith(_AppFile value, $Res Function(_AppFile) _then) = __$AppFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'name') String name,@JsonKey(name: 'size') int? size,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'cloud_path') String cloudPath,@JsonKey(includeFromJson: false, includeToJson: false) String? localPath,@JsonKey(name: 'blur_hash') String? blurHash,@JsonKey(name: 'width') int? width,@JsonKey(name: 'height') int? height
});




}
/// @nodoc
class __$AppFileCopyWithImpl<$Res>
    implements _$AppFileCopyWith<$Res> {
  __$AppFileCopyWithImpl(this._self, this._then);

  final _AppFile _self;
  final $Res Function(_AppFile) _then;

/// Create a copy of AppFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? size = freezed,Object? mimeType = null,Object? createdAt = null,Object? cloudPath = null,Object? localPath = freezed,Object? blurHash = freezed,Object? width = freezed,Object? height = freezed,}) {
  return _then(_AppFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,cloudPath: null == cloudPath ? _self.cloudPath : cloudPath // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
