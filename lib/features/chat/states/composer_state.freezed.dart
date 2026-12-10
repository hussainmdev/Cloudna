// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'composer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComposerState {

 ComposerMode get mode; Message? get attachedMessage; XFile? get attachedImage;
/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComposerStateCopyWith<ComposerState> get copyWith => _$ComposerStateCopyWithImpl<ComposerState>(this as ComposerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComposerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComposerState&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.attachedMessage, _this.attachedMessage) || other.attachedMessage == _this.attachedMessage)&&(identical(other.attachedImage, _this.attachedImage) || other.attachedImage == _this.attachedImage));
}


@override
int get hashCode {
  final _this = this as ComposerState;
  return Object.hash(runtimeType,_this.mode,_this.attachedMessage,_this.attachedImage);
}

@override
String toString() {
  final _this = this as ComposerState;
  return 'ComposerState(mode: ${_this.mode}, attachedMessage: ${_this.attachedMessage}, attachedImage: ${_this.attachedImage})';
}


}

/// @nodoc
abstract mixin class $ComposerStateCopyWith<$Res>  {
  factory $ComposerStateCopyWith(ComposerState value, $Res Function(ComposerState) _then) = _$ComposerStateCopyWithImpl;
@useResult
$Res call({
 ComposerMode mode, Message? attachedMessage, XFile? attachedImage
});


$MessageCopyWith<$Res>? get attachedMessage;

}
/// @nodoc
class _$ComposerStateCopyWithImpl<$Res>
    implements $ComposerStateCopyWith<$Res> {
  _$ComposerStateCopyWithImpl(this._self, this._then);

  final ComposerState _self;
  final $Res Function(ComposerState) _then;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? attachedMessage = freezed,Object? attachedImage = freezed,}) {
  return _then(ComposerState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ComposerMode,attachedMessage: freezed == attachedMessage ? _self.attachedMessage : attachedMessage // ignore: cast_nullable_to_non_nullable
as Message?,attachedImage: freezed == attachedImage ? _self.attachedImage : attachedImage // ignore: cast_nullable_to_non_nullable
as XFile?,
  ));
}
/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get attachedMessage {
    if (_self.attachedMessage == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.attachedMessage!, (value) {
    return _then(_self.copyWith(attachedMessage: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComposerState].
extension ComposerStatePatterns on ComposerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComposerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComposerState value)  $default,){
final _that = this;
switch (_that) {
case _ComposerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComposerState value)?  $default,){
final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ComposerMode mode,  Message? attachedMessage,  XFile? attachedImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that.mode,_that.attachedMessage,_that.attachedImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ComposerMode mode,  Message? attachedMessage,  XFile? attachedImage)  $default,) {final _that = this;
switch (_that) {
case _ComposerState():
return $default(_that.mode,_that.attachedMessage,_that.attachedImage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ComposerMode mode,  Message? attachedMessage,  XFile? attachedImage)?  $default,) {final _that = this;
switch (_that) {
case _ComposerState() when $default != null:
return $default(_that.mode,_that.attachedMessage,_that.attachedImage);case _:
  return null;

}
}

}

/// @nodoc


class _ComposerState implements ComposerState {
  const _ComposerState({this.mode = ComposerMode.none, this.attachedMessage, this.attachedImage});
  

@override@JsonKey() final  ComposerMode mode;
@override final  Message? attachedMessage;
@override final  XFile? attachedImage;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComposerStateCopyWith<_ComposerState> get copyWith => __$ComposerStateCopyWithImpl<_ComposerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComposerState&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.attachedMessage, attachedMessage) || other.attachedMessage == attachedMessage)&&(identical(other.attachedImage, attachedImage) || other.attachedImage == attachedImage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,attachedMessage,attachedImage);
}

@override
String toString() {
    return 'ComposerState(mode: $mode, attachedMessage: $attachedMessage, attachedImage: $attachedImage)';
}


}

/// @nodoc
abstract mixin class _$ComposerStateCopyWith<$Res> implements $ComposerStateCopyWith<$Res> {
  factory _$ComposerStateCopyWith(_ComposerState value, $Res Function(_ComposerState) _then) = __$ComposerStateCopyWithImpl;
@override @useResult
$Res call({
 ComposerMode mode, Message? attachedMessage, XFile? attachedImage
});


@override $MessageCopyWith<$Res>? get attachedMessage;

}
/// @nodoc
class __$ComposerStateCopyWithImpl<$Res>
    implements _$ComposerStateCopyWith<$Res> {
  __$ComposerStateCopyWithImpl(this._self, this._then);

  final _ComposerState _self;
  final $Res Function(_ComposerState) _then;

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? attachedMessage = freezed,Object? attachedImage = freezed,}) {
  return _then(_ComposerState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ComposerMode,attachedMessage: freezed == attachedMessage ? _self.attachedMessage : attachedMessage // ignore: cast_nullable_to_non_nullable
as Message?,attachedImage: freezed == attachedImage ? _self.attachedImage : attachedImage // ignore: cast_nullable_to_non_nullable
as XFile?,
  ));
}

/// Create a copy of ComposerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get attachedMessage {
    if (_self.attachedMessage == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.attachedMessage!, (value) {
    return _then(_self.copyWith(attachedMessage: value));
  });
}
}

// dart format on
