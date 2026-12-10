// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessagePayload {

 int get version;@JsonKey(name: 'id') String get id;@JsonKey(name: 'text') String? get text;@JsonKey(name: 'sender_id') String get senderId;@JsonKey(name: 'client_timestamp') DateTime get clientTimestamp;@JsonKey(name: 'last_edited_at') DateTime? get lastEditedAt;@JsonKey(name: 'attachment') AppFile? get attachment;@JsonKey(name: 'replied_to_id') String? get repliedToId;
/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagePayloadCopyWith<MessagePayload> get copyWith => _$MessagePayloadCopyWithImpl<MessagePayload>(this as MessagePayload, _$identity);

  /// Serializes this MessagePayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessagePayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagePayload&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.senderId, _this.senderId) || other.senderId == _this.senderId)&&(identical(other.clientTimestamp, _this.clientTimestamp) || other.clientTimestamp == _this.clientTimestamp)&&(identical(other.lastEditedAt, _this.lastEditedAt) || other.lastEditedAt == _this.lastEditedAt)&&(identical(other.attachment, _this.attachment) || other.attachment == _this.attachment)&&(identical(other.repliedToId, _this.repliedToId) || other.repliedToId == _this.repliedToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessagePayload;
  return Object.hash(runtimeType,_this.version,_this.id,_this.text,_this.senderId,_this.clientTimestamp,_this.lastEditedAt,_this.attachment,_this.repliedToId);
}

@override
String toString() {
  final _this = this as MessagePayload;
  return 'MessagePayload(version: ${_this.version}, id: ${_this.id}, text: ${_this.text}, senderId: ${_this.senderId}, clientTimestamp: ${_this.clientTimestamp}, lastEditedAt: ${_this.lastEditedAt}, attachment: ${_this.attachment}, repliedToId: ${_this.repliedToId})';
}


}

/// @nodoc
abstract mixin class $MessagePayloadCopyWith<$Res>  {
  factory $MessagePayloadCopyWith(MessagePayload value, $Res Function(MessagePayload) _then) = _$MessagePayloadCopyWithImpl;
@useResult
$Res call({
 int version,@JsonKey(name: 'id') String id,@JsonKey(name: 'text') String? text,@JsonKey(name: 'sender_id') String senderId,@JsonKey(name: 'client_timestamp') DateTime clientTimestamp,@JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,@JsonKey(name: 'attachment') AppFile? attachment,@JsonKey(name: 'replied_to_id') String? repliedToId
});


$AppFileCopyWith<$Res>? get attachment;

}
/// @nodoc
class _$MessagePayloadCopyWithImpl<$Res>
    implements $MessagePayloadCopyWith<$Res> {
  _$MessagePayloadCopyWithImpl(this._self, this._then);

  final MessagePayload _self;
  final $Res Function(MessagePayload) _then;

/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? id = null,Object? text = freezed,Object? senderId = null,Object? clientTimestamp = null,Object? lastEditedAt = freezed,Object? attachment = freezed,Object? repliedToId = freezed,}) {
  return _then(MessagePayload(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,clientTimestamp: null == clientTimestamp ? _self.clientTimestamp : clientTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as AppFile?,repliedToId: freezed == repliedToId ? _self.repliedToId : repliedToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFileCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AppFileCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
}
}


/// Adds pattern-matching-related methods to [MessagePayload].
extension MessagePayloadPatterns on MessagePayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagePayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagePayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagePayload value)  $default,){
final _that = this;
switch (_that) {
case _MessagePayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagePayload value)?  $default,){
final _that = this;
switch (_that) {
case _MessagePayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version, @JsonKey(name: 'id')  String id, @JsonKey(name: 'text')  String? text, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment')  AppFile? attachment, @JsonKey(name: 'replied_to_id')  String? repliedToId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagePayload() when $default != null:
return $default(_that.version,_that.id,_that.text,_that.senderId,_that.clientTimestamp,_that.lastEditedAt,_that.attachment,_that.repliedToId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version, @JsonKey(name: 'id')  String id, @JsonKey(name: 'text')  String? text, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment')  AppFile? attachment, @JsonKey(name: 'replied_to_id')  String? repliedToId)  $default,) {final _that = this;
switch (_that) {
case _MessagePayload():
return $default(_that.version,_that.id,_that.text,_that.senderId,_that.clientTimestamp,_that.lastEditedAt,_that.attachment,_that.repliedToId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version, @JsonKey(name: 'id')  String id, @JsonKey(name: 'text')  String? text, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'last_edited_at')  DateTime? lastEditedAt, @JsonKey(name: 'attachment')  AppFile? attachment, @JsonKey(name: 'replied_to_id')  String? repliedToId)?  $default,) {final _that = this;
switch (_that) {
case _MessagePayload() when $default != null:
return $default(_that.version,_that.id,_that.text,_that.senderId,_that.clientTimestamp,_that.lastEditedAt,_that.attachment,_that.repliedToId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagePayload extends MessagePayload {
  const _MessagePayload({this.version = 3, @JsonKey(name: 'id') required this.id, @JsonKey(name: 'text') this.text, @JsonKey(name: 'sender_id') required this.senderId, @JsonKey(name: 'client_timestamp') required this.clientTimestamp, @JsonKey(name: 'last_edited_at') this.lastEditedAt, @JsonKey(name: 'attachment') this.attachment, @JsonKey(name: 'replied_to_id') this.repliedToId}): super._();
  factory _MessagePayload.fromJson(Map<String, dynamic> json) => _$MessagePayloadFromJson(json);

@override@JsonKey() final  int version;
@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'text') final  String? text;
@override@JsonKey(name: 'sender_id') final  String senderId;
@override@JsonKey(name: 'client_timestamp') final  DateTime clientTimestamp;
@override@JsonKey(name: 'last_edited_at') final  DateTime? lastEditedAt;
@override@JsonKey(name: 'attachment') final  AppFile? attachment;
@override@JsonKey(name: 'replied_to_id') final  String? repliedToId;

/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagePayloadCopyWith<_MessagePayload> get copyWith => __$MessagePayloadCopyWithImpl<_MessagePayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagePayloadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagePayload&&(identical(other.version, version) || other.version == version)&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.clientTimestamp, clientTimestamp) || other.clientTimestamp == clientTimestamp)&&(identical(other.lastEditedAt, lastEditedAt) || other.lastEditedAt == lastEditedAt)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.repliedToId, repliedToId) || other.repliedToId == repliedToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,id,text,senderId,clientTimestamp,lastEditedAt,attachment,repliedToId);
}

@override
String toString() {
    return 'MessagePayload(version: $version, id: $id, text: $text, senderId: $senderId, clientTimestamp: $clientTimestamp, lastEditedAt: $lastEditedAt, attachment: $attachment, repliedToId: $repliedToId)';
}


}

/// @nodoc
abstract mixin class _$MessagePayloadCopyWith<$Res> implements $MessagePayloadCopyWith<$Res> {
  factory _$MessagePayloadCopyWith(_MessagePayload value, $Res Function(_MessagePayload) _then) = __$MessagePayloadCopyWithImpl;
@override @useResult
$Res call({
 int version,@JsonKey(name: 'id') String id,@JsonKey(name: 'text') String? text,@JsonKey(name: 'sender_id') String senderId,@JsonKey(name: 'client_timestamp') DateTime clientTimestamp,@JsonKey(name: 'last_edited_at') DateTime? lastEditedAt,@JsonKey(name: 'attachment') AppFile? attachment,@JsonKey(name: 'replied_to_id') String? repliedToId
});


@override $AppFileCopyWith<$Res>? get attachment;

}
/// @nodoc
class __$MessagePayloadCopyWithImpl<$Res>
    implements _$MessagePayloadCopyWith<$Res> {
  __$MessagePayloadCopyWithImpl(this._self, this._then);

  final _MessagePayload _self;
  final $Res Function(_MessagePayload) _then;

/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? id = null,Object? text = freezed,Object? senderId = null,Object? clientTimestamp = null,Object? lastEditedAt = freezed,Object? attachment = freezed,Object? repliedToId = freezed,}) {
  return _then(_MessagePayload(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,clientTimestamp: null == clientTimestamp ? _self.clientTimestamp : clientTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as AppFile?,repliedToId: freezed == repliedToId ? _self.repliedToId : repliedToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MessagePayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFileCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AppFileCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
}
}

// dart format on
