// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'encrypted_message_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EncryptedMessagePayload {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'ciphertext') String get ciphertext;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'last_edited_at') DateTime? get lastEditedAt;@JsonKey(name: 'attachment_id') String? get attachmentId;@JsonKey(name: 'replied_to_id') String? get repliedToId;
/// Create a copy of EncryptedMessagePayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EncryptedMessagePayloadCopyWith<EncryptedMessagePayload> get copyWith => _$EncryptedMessagePayloadCopyWithImpl<EncryptedMessagePayload>(this as EncryptedMessagePayload, _$identity);

  /// Serializes this EncryptedMessagePayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EncryptedMessagePayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EncryptedMessagePayload&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ciphertext, _this.ciphertext) || other.ciphertext == _this.ciphertext)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastEditedAt, _this.lastEditedAt) || other.lastEditedAt == _this.lastEditedAt)&&(identical(other.attachmentId, _this.attachmentId) || other.attachmentId == _this.attachmentId)&&(identical(other.repliedToId, _this.repliedToId) || other.repliedToId == _this.repliedToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EncryptedMessagePayload;
  return Object.hash(runtimeType,_this.id,_this.ciphertext,_this.createdAt,_this.lastEditedAt,_this.attachmentId,_this.repliedToId);
}

@override
String toString() {
  final _this = this as EncryptedMessagePayload;
  return 'EncryptedMessagePayload(id: ${_this.id}, ciphertext: ${_this.ciphertext}, createdAt: ${_this.createdAt}, lastEditedAt: ${_this.lastEditedAt}, attachmentId: ${_this.attachmentId}, repliedToId: ${_this.repliedToId})';
}


}

/// @nodoc
abstract mixin class $EncryptedMessagePayloadCopyWith<$Res>  {
  factory $EncryptedMessagePayloadCopyWith(EncryptedMessagePayload value, $Res Function(EncryptedMessagePayload) _then) = _$EncryptedMessagePayloadCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'ciphertext') String ciphertext,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,@JsonKey(name: 'attachment_id') String? attachmentId,@JsonKey(name: 'replied_to_id') String? repliedToId
});




}
/// @nodoc
class _$EncryptedMessagePayloadCopyWithImpl<$Res>
    implements $EncryptedMessagePayloadCopyWith<$Res> {
  _$EncryptedMessagePayloadCopyWithImpl(this._self, this._then);

  final EncryptedMessagePayload _self;
  final $Res Function(EncryptedMessagePayload) _then;

/// Create a copy of EncryptedMessagePayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ciphertext = null,Object? createdAt = null,Object? lastEditedAt = freezed,Object? attachmentId = freezed,Object? repliedToId = freezed,}) {
  return _then(EncryptedMessagePayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ciphertext: null == ciphertext ? _self.ciphertext : ciphertext // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentId: freezed == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String?,repliedToId: freezed == repliedToId ? _self.repliedToId : repliedToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EncryptedMessagePayload].
extension EncryptedMessagePayloadPatterns on EncryptedMessagePayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EncryptedMessagePayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EncryptedMessagePayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EncryptedMessagePayload value)  $default,){
final _that = this;
switch (_that) {
case _EncryptedMessagePayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EncryptedMessagePayload value)?  $default,){
final _that = this;
switch (_that) {
case _EncryptedMessagePayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'ciphertext')  String ciphertext, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment_id')  String? attachmentId, @JsonKey(name: 'replied_to_id')  String? repliedToId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EncryptedMessagePayload() when $default != null:
return $default(_that.id,_that.ciphertext,_that.createdAt,_that.lastEditedAt,_that.attachmentId,_that.repliedToId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'ciphertext')  String ciphertext, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment_id')  String? attachmentId, @JsonKey(name: 'replied_to_id')  String? repliedToId)  $default,) {final _that = this;
switch (_that) {
case _EncryptedMessagePayload():
return $default(_that.id,_that.ciphertext,_that.createdAt,_that.lastEditedAt,_that.attachmentId,_that.repliedToId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'ciphertext')  String ciphertext, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment_id')  String? attachmentId, @JsonKey(name: 'replied_to_id')  String? repliedToId)?  $default,) {final _that = this;
switch (_that) {
case _EncryptedMessagePayload() when $default != null:
return $default(_that.id,_that.ciphertext,_that.createdAt,_that.lastEditedAt,_that.attachmentId,_that.repliedToId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EncryptedMessagePayload extends EncryptedMessagePayload {
  const _EncryptedMessagePayload({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'ciphertext') required this.ciphertext, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'last_edited_at') this.lastEditedAt, @JsonKey(name: 'attachment_id') this.attachmentId, @JsonKey(name: 'replied_to_id') this.repliedToId}): super._();
  factory _EncryptedMessagePayload.fromJson(Map<String, dynamic> json) => _$EncryptedMessagePayloadFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'ciphertext') final  String ciphertext;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'last_edited_at') final  DateTime? lastEditedAt;
@override@JsonKey(name: 'attachment_id') final  String? attachmentId;
@override@JsonKey(name: 'replied_to_id') final  String? repliedToId;

/// Create a copy of EncryptedMessagePayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EncryptedMessagePayloadCopyWith<_EncryptedMessagePayload> get copyWith => __$EncryptedMessagePayloadCopyWithImpl<_EncryptedMessagePayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EncryptedMessagePayloadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EncryptedMessagePayload&&(identical(other.id, id) || other.id == id)&&(identical(other.ciphertext, ciphertext) || other.ciphertext == ciphertext)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastEditedAt, lastEditedAt) || other.lastEditedAt == lastEditedAt)&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.repliedToId, repliedToId) || other.repliedToId == repliedToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,ciphertext,createdAt,lastEditedAt,attachmentId,repliedToId);
}

@override
String toString() {
    return 'EncryptedMessagePayload(id: $id, ciphertext: $ciphertext, createdAt: $createdAt, lastEditedAt: $lastEditedAt, attachmentId: $attachmentId, repliedToId: $repliedToId)';
}


}

/// @nodoc
abstract mixin class _$EncryptedMessagePayloadCopyWith<$Res> implements $EncryptedMessagePayloadCopyWith<$Res> {
  factory _$EncryptedMessagePayloadCopyWith(_EncryptedMessagePayload value, $Res Function(_EncryptedMessagePayload) _then) = __$EncryptedMessagePayloadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'ciphertext') String ciphertext,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,@JsonKey(name: 'attachment_id') String? attachmentId,@JsonKey(name: 'replied_to_id') String? repliedToId
});




}
/// @nodoc
class __$EncryptedMessagePayloadCopyWithImpl<$Res>
    implements _$EncryptedMessagePayloadCopyWith<$Res> {
  __$EncryptedMessagePayloadCopyWithImpl(this._self, this._then);

  final _EncryptedMessagePayload _self;
  final $Res Function(_EncryptedMessagePayload) _then;

/// Create a copy of EncryptedMessagePayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ciphertext = null,Object? createdAt = null,Object? lastEditedAt = freezed,Object? attachmentId = freezed,Object? repliedToId = freezed,}) {
  return _then(_EncryptedMessagePayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ciphertext: null == ciphertext ? _self.ciphertext : ciphertext // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentId: freezed == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String?,repliedToId: freezed == repliedToId ? _self.repliedToId : repliedToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
