// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_notifier_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatNotifierState {

 bool get isLoadingOlder; bool get isLoadingNewer; bool get hasOlder; bool get hasNewer; bool get detachedMode; String? get jumpedToMessageId; bool get highlightJumpedTo;
/// Create a copy of ChatNotifierState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatNotifierStateCopyWith<ChatNotifierState> get copyWith => _$ChatNotifierStateCopyWithImpl<ChatNotifierState>(this as ChatNotifierState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChatNotifierState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatNotifierState&&(identical(other.isLoadingOlder, _this.isLoadingOlder) || other.isLoadingOlder == _this.isLoadingOlder)&&(identical(other.isLoadingNewer, _this.isLoadingNewer) || other.isLoadingNewer == _this.isLoadingNewer)&&(identical(other.hasOlder, _this.hasOlder) || other.hasOlder == _this.hasOlder)&&(identical(other.hasNewer, _this.hasNewer) || other.hasNewer == _this.hasNewer)&&(identical(other.detachedMode, _this.detachedMode) || other.detachedMode == _this.detachedMode)&&(identical(other.jumpedToMessageId, _this.jumpedToMessageId) || other.jumpedToMessageId == _this.jumpedToMessageId)&&(identical(other.highlightJumpedTo, _this.highlightJumpedTo) || other.highlightJumpedTo == _this.highlightJumpedTo));
}


@override
int get hashCode {
  final _this = this as ChatNotifierState;
  return Object.hash(runtimeType,_this.isLoadingOlder,_this.isLoadingNewer,_this.hasOlder,_this.hasNewer,_this.detachedMode,_this.jumpedToMessageId,_this.highlightJumpedTo);
}

@override
String toString() {
  final _this = this as ChatNotifierState;
  return 'ChatNotifierState(isLoadingOlder: ${_this.isLoadingOlder}, isLoadingNewer: ${_this.isLoadingNewer}, hasOlder: ${_this.hasOlder}, hasNewer: ${_this.hasNewer}, detachedMode: ${_this.detachedMode}, jumpedToMessageId: ${_this.jumpedToMessageId}, highlightJumpedTo: ${_this.highlightJumpedTo})';
}


}

/// @nodoc
abstract mixin class $ChatNotifierStateCopyWith<$Res>  {
  factory $ChatNotifierStateCopyWith(ChatNotifierState value, $Res Function(ChatNotifierState) _then) = _$ChatNotifierStateCopyWithImpl;
@useResult
$Res call({
 bool isLoadingOlder, bool isLoadingNewer, bool hasOlder, bool hasNewer, bool detachedMode, String? jumpedToMessageId, bool highlightJumpedTo
});




}
/// @nodoc
class _$ChatNotifierStateCopyWithImpl<$Res>
    implements $ChatNotifierStateCopyWith<$Res> {
  _$ChatNotifierStateCopyWithImpl(this._self, this._then);

  final ChatNotifierState _self;
  final $Res Function(ChatNotifierState) _then;

/// Create a copy of ChatNotifierState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoadingOlder = null,Object? isLoadingNewer = null,Object? hasOlder = null,Object? hasNewer = null,Object? detachedMode = null,Object? jumpedToMessageId = freezed,Object? highlightJumpedTo = null,}) {
  return _then(ChatNotifierState(
isLoadingOlder: null == isLoadingOlder ? _self.isLoadingOlder : isLoadingOlder // ignore: cast_nullable_to_non_nullable
as bool,isLoadingNewer: null == isLoadingNewer ? _self.isLoadingNewer : isLoadingNewer // ignore: cast_nullable_to_non_nullable
as bool,hasOlder: null == hasOlder ? _self.hasOlder : hasOlder // ignore: cast_nullable_to_non_nullable
as bool,hasNewer: null == hasNewer ? _self.hasNewer : hasNewer // ignore: cast_nullable_to_non_nullable
as bool,detachedMode: null == detachedMode ? _self.detachedMode : detachedMode // ignore: cast_nullable_to_non_nullable
as bool,jumpedToMessageId: freezed == jumpedToMessageId ? _self.jumpedToMessageId : jumpedToMessageId // ignore: cast_nullable_to_non_nullable
as String?,highlightJumpedTo: null == highlightJumpedTo ? _self.highlightJumpedTo : highlightJumpedTo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatNotifierState].
extension ChatNotifierStatePatterns on ChatNotifierState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatNotifierState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatNotifierState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatNotifierState value)  $default,){
final _that = this;
switch (_that) {
case _ChatNotifierState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatNotifierState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatNotifierState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoadingOlder,  bool isLoadingNewer,  bool hasOlder,  bool hasNewer,  bool detachedMode,  String? jumpedToMessageId,  bool highlightJumpedTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatNotifierState() when $default != null:
return $default(_that.isLoadingOlder,_that.isLoadingNewer,_that.hasOlder,_that.hasNewer,_that.detachedMode,_that.jumpedToMessageId,_that.highlightJumpedTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoadingOlder,  bool isLoadingNewer,  bool hasOlder,  bool hasNewer,  bool detachedMode,  String? jumpedToMessageId,  bool highlightJumpedTo)  $default,) {final _that = this;
switch (_that) {
case _ChatNotifierState():
return $default(_that.isLoadingOlder,_that.isLoadingNewer,_that.hasOlder,_that.hasNewer,_that.detachedMode,_that.jumpedToMessageId,_that.highlightJumpedTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoadingOlder,  bool isLoadingNewer,  bool hasOlder,  bool hasNewer,  bool detachedMode,  String? jumpedToMessageId,  bool highlightJumpedTo)?  $default,) {final _that = this;
switch (_that) {
case _ChatNotifierState() when $default != null:
return $default(_that.isLoadingOlder,_that.isLoadingNewer,_that.hasOlder,_that.hasNewer,_that.detachedMode,_that.jumpedToMessageId,_that.highlightJumpedTo);case _:
  return null;

}
}

}

/// @nodoc


class _ChatNotifierState implements ChatNotifierState {
  const _ChatNotifierState({this.isLoadingOlder = false, this.isLoadingNewer = false, this.hasOlder = true, this.hasNewer = true, this.detachedMode = false, this.jumpedToMessageId, this.highlightJumpedTo = false});
  

@override@JsonKey() final  bool isLoadingOlder;
@override@JsonKey() final  bool isLoadingNewer;
@override@JsonKey() final  bool hasOlder;
@override@JsonKey() final  bool hasNewer;
@override@JsonKey() final  bool detachedMode;
@override final  String? jumpedToMessageId;
@override@JsonKey() final  bool highlightJumpedTo;

/// Create a copy of ChatNotifierState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatNotifierStateCopyWith<_ChatNotifierState> get copyWith => __$ChatNotifierStateCopyWithImpl<_ChatNotifierState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatNotifierState&&(identical(other.isLoadingOlder, isLoadingOlder) || other.isLoadingOlder == isLoadingOlder)&&(identical(other.isLoadingNewer, isLoadingNewer) || other.isLoadingNewer == isLoadingNewer)&&(identical(other.hasOlder, hasOlder) || other.hasOlder == hasOlder)&&(identical(other.hasNewer, hasNewer) || other.hasNewer == hasNewer)&&(identical(other.detachedMode, detachedMode) || other.detachedMode == detachedMode)&&(identical(other.jumpedToMessageId, jumpedToMessageId) || other.jumpedToMessageId == jumpedToMessageId)&&(identical(other.highlightJumpedTo, highlightJumpedTo) || other.highlightJumpedTo == highlightJumpedTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoadingOlder,isLoadingNewer,hasOlder,hasNewer,detachedMode,jumpedToMessageId,highlightJumpedTo);
}

@override
String toString() {
    return 'ChatNotifierState(isLoadingOlder: $isLoadingOlder, isLoadingNewer: $isLoadingNewer, hasOlder: $hasOlder, hasNewer: $hasNewer, detachedMode: $detachedMode, jumpedToMessageId: $jumpedToMessageId, highlightJumpedTo: $highlightJumpedTo)';
}


}

/// @nodoc
abstract mixin class _$ChatNotifierStateCopyWith<$Res> implements $ChatNotifierStateCopyWith<$Res> {
  factory _$ChatNotifierStateCopyWith(_ChatNotifierState value, $Res Function(_ChatNotifierState) _then) = __$ChatNotifierStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoadingOlder, bool isLoadingNewer, bool hasOlder, bool hasNewer, bool detachedMode, String? jumpedToMessageId, bool highlightJumpedTo
});




}
/// @nodoc
class __$ChatNotifierStateCopyWithImpl<$Res>
    implements _$ChatNotifierStateCopyWith<$Res> {
  __$ChatNotifierStateCopyWithImpl(this._self, this._then);

  final _ChatNotifierState _self;
  final $Res Function(_ChatNotifierState) _then;

/// Create a copy of ChatNotifierState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoadingOlder = null,Object? isLoadingNewer = null,Object? hasOlder = null,Object? hasNewer = null,Object? detachedMode = null,Object? jumpedToMessageId = freezed,Object? highlightJumpedTo = null,}) {
  return _then(_ChatNotifierState(
isLoadingOlder: null == isLoadingOlder ? _self.isLoadingOlder : isLoadingOlder // ignore: cast_nullable_to_non_nullable
as bool,isLoadingNewer: null == isLoadingNewer ? _self.isLoadingNewer : isLoadingNewer // ignore: cast_nullable_to_non_nullable
as bool,hasOlder: null == hasOlder ? _self.hasOlder : hasOlder // ignore: cast_nullable_to_non_nullable
as bool,hasNewer: null == hasNewer ? _self.hasNewer : hasNewer // ignore: cast_nullable_to_non_nullable
as bool,detachedMode: null == detachedMode ? _self.detachedMode : detachedMode // ignore: cast_nullable_to_non_nullable
as bool,jumpedToMessageId: freezed == jumpedToMessageId ? _self.jumpedToMessageId : jumpedToMessageId // ignore: cast_nullable_to_non_nullable
as String?,highlightJumpedTo: null == highlightJumpedTo ? _self.highlightJumpedTo : highlightJumpedTo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
