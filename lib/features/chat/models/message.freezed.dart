// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Message {

 String get id; String? get text; DateTime get timestamp; bool get isMine; MessageStatus get status; DateTime? get lastEditedAt; AppFile? get attachment; Message? get repliedTo;/// Server `created_at`. Null until the server has confirmed the message.
 DateTime? get createdAt;
/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageCopyWith<Message> get copyWith => _$MessageCopyWithImpl<Message>(this as Message, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Message;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Message&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.lastEditedAt, _this.lastEditedAt) || other.lastEditedAt == _this.lastEditedAt)&&(identical(other.attachment, _this.attachment) || other.attachment == _this.attachment)&&(identical(other.repliedTo, _this.repliedTo) || other.repliedTo == _this.repliedTo)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as Message;
  return Object.hash(runtimeType,_this.id,_this.text,_this.timestamp,_this.isMine,_this.status,_this.lastEditedAt,_this.attachment,_this.repliedTo,_this.createdAt);
}

@override
String toString() {
  final _this = this as Message;
  return 'Message(id: ${_this.id}, text: ${_this.text}, timestamp: ${_this.timestamp}, isMine: ${_this.isMine}, status: ${_this.status}, lastEditedAt: ${_this.lastEditedAt}, attachment: ${_this.attachment}, repliedTo: ${_this.repliedTo}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MessageCopyWith<$Res>  {
  factory $MessageCopyWith(Message value, $Res Function(Message) _then) = _$MessageCopyWithImpl;
@useResult
$Res call({
 String id, String? text, DateTime timestamp, bool isMine, MessageStatus status, DateTime? lastEditedAt, AppFile? attachment, Message? repliedTo, DateTime? createdAt
});


$AppFileCopyWith<$Res>? get attachment;$MessageCopyWith<$Res>? get repliedTo;

}
/// @nodoc
class _$MessageCopyWithImpl<$Res>
    implements $MessageCopyWith<$Res> {
  _$MessageCopyWithImpl(this._self, this._then);

  final Message _self;
  final $Res Function(Message) _then;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = freezed,Object? timestamp = null,Object? isMine = null,Object? status = null,Object? lastEditedAt = freezed,Object? attachment = freezed,Object? repliedTo = freezed,Object? createdAt = freezed,}) {
  return _then(Message(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessageStatus,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as AppFile?,repliedTo: freezed == repliedTo ? _self.repliedTo : repliedTo // ignore: cast_nullable_to_non_nullable
as Message?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Message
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
}/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get repliedTo {
    if (_self.repliedTo == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.repliedTo!, (value) {
    return _then(_self.copyWith(repliedTo: value));
  });
}
}


/// Adds pattern-matching-related methods to [Message].
extension MessagePatterns on Message {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Message value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Message() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Message value)  $default,){
final _that = this;
switch (_that) {
case _Message():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Message value)?  $default,){
final _that = this;
switch (_that) {
case _Message() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? text,  DateTime timestamp,  bool isMine,  MessageStatus status,  DateTime? lastEditedAt,  AppFile? attachment,  Message? repliedTo,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Message() when $default != null:
return $default(_that.id,_that.text,_that.timestamp,_that.isMine,_that.status,_that.lastEditedAt,_that.attachment,_that.repliedTo,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? text,  DateTime timestamp,  bool isMine,  MessageStatus status,  DateTime? lastEditedAt,  AppFile? attachment,  Message? repliedTo,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Message():
return $default(_that.id,_that.text,_that.timestamp,_that.isMine,_that.status,_that.lastEditedAt,_that.attachment,_that.repliedTo,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? text,  DateTime timestamp,  bool isMine,  MessageStatus status,  DateTime? lastEditedAt,  AppFile? attachment,  Message? repliedTo,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Message() when $default != null:
return $default(_that.id,_that.text,_that.timestamp,_that.isMine,_that.status,_that.lastEditedAt,_that.attachment,_that.repliedTo,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _Message extends Message {
  const _Message({required this.id, this.text, required this.timestamp, required this.isMine, this.status = MessageStatus.sending, this.lastEditedAt, this.attachment, this.repliedTo, this.createdAt}): super._();
  

@override final  String id;
@override final  String? text;
@override final  DateTime timestamp;
@override final  bool isMine;
@override@JsonKey() final  MessageStatus status;
@override final  DateTime? lastEditedAt;
@override final  AppFile? attachment;
@override final  Message? repliedTo;
/// Server `created_at`. Null until the server has confirmed the message.
@override final  DateTime? createdAt;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageCopyWith<_Message> get copyWith => __$MessageCopyWithImpl<_Message>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Message&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastEditedAt, lastEditedAt) || other.lastEditedAt == lastEditedAt)&&(identical(other.attachment, attachment) || other.attachment == attachment)&&(identical(other.repliedTo, repliedTo) || other.repliedTo == repliedTo)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,text,timestamp,isMine,status,lastEditedAt,attachment,repliedTo,createdAt);
}

@override
String toString() {
    return 'Message(id: $id, text: $text, timestamp: $timestamp, isMine: $isMine, status: $status, lastEditedAt: $lastEditedAt, attachment: $attachment, repliedTo: $repliedTo, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageCopyWith<$Res> implements $MessageCopyWith<$Res> {
  factory _$MessageCopyWith(_Message value, $Res Function(_Message) _then) = __$MessageCopyWithImpl;
@override @useResult
$Res call({
 String id, String? text, DateTime timestamp, bool isMine, MessageStatus status, DateTime? lastEditedAt, AppFile? attachment, Message? repliedTo, DateTime? createdAt
});


@override $AppFileCopyWith<$Res>? get attachment;@override $MessageCopyWith<$Res>? get repliedTo;

}
/// @nodoc
class __$MessageCopyWithImpl<$Res>
    implements _$MessageCopyWith<$Res> {
  __$MessageCopyWithImpl(this._self, this._then);

  final _Message _self;
  final $Res Function(_Message) _then;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = freezed,Object? timestamp = null,Object? isMine = null,Object? status = null,Object? lastEditedAt = freezed,Object? attachment = freezed,Object? repliedTo = freezed,Object? createdAt = freezed,}) {
  return _then(_Message(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessageStatus,lastEditedAt: freezed == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as AppFile?,repliedTo: freezed == repliedTo ? _self.repliedTo : repliedTo // ignore: cast_nullable_to_non_nullable
as Message?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Message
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
}/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get repliedTo {
    if (_self.repliedTo == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.repliedTo!, (value) {
    return _then(_self.copyWith(repliedTo: value));
  });
}
}

// dart format on
