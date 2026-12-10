// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'space_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpaceState {

 Uint8List get spaceKey; String get spaceId;
/// Create a copy of SpaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpaceStateCopyWith<SpaceState> get copyWith => _$SpaceStateCopyWithImpl<SpaceState>(this as SpaceState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpaceState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpaceState&&const DeepCollectionEquality().equals(other.spaceKey, _this.spaceKey)&&(identical(other.spaceId, _this.spaceId) || other.spaceId == _this.spaceId));
}


@override
int get hashCode {
  final _this = this as SpaceState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.spaceKey),_this.spaceId);
}

@override
String toString() {
  final _this = this as SpaceState;
  return 'SpaceState(spaceKey: ${_this.spaceKey}, spaceId: ${_this.spaceId})';
}


}

/// @nodoc
abstract mixin class $SpaceStateCopyWith<$Res>  {
  factory $SpaceStateCopyWith(SpaceState value, $Res Function(SpaceState) _then) = _$SpaceStateCopyWithImpl;
@useResult
$Res call({
 Uint8List spaceKey, String spaceId
});




}
/// @nodoc
class _$SpaceStateCopyWithImpl<$Res>
    implements $SpaceStateCopyWith<$Res> {
  _$SpaceStateCopyWithImpl(this._self, this._then);

  final SpaceState _self;
  final $Res Function(SpaceState) _then;

/// Create a copy of SpaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spaceKey = null,Object? spaceId = null,}) {
  return _then(SpaceState(
spaceKey: null == spaceKey ? _self.spaceKey : spaceKey // ignore: cast_nullable_to_non_nullable
as Uint8List,spaceId: null == spaceId ? _self.spaceId : spaceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SpaceState].
extension SpaceStatePatterns on SpaceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpaceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpaceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpaceState value)  $default,){
final _that = this;
switch (_that) {
case _SpaceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpaceState value)?  $default,){
final _that = this;
switch (_that) {
case _SpaceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List spaceKey,  String spaceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpaceState() when $default != null:
return $default(_that.spaceKey,_that.spaceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List spaceKey,  String spaceId)  $default,) {final _that = this;
switch (_that) {
case _SpaceState():
return $default(_that.spaceKey,_that.spaceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List spaceKey,  String spaceId)?  $default,) {final _that = this;
switch (_that) {
case _SpaceState() when $default != null:
return $default(_that.spaceKey,_that.spaceId);case _:
  return null;

}
}

}

/// @nodoc


class _SpaceState implements SpaceState {
  const _SpaceState({required this.spaceKey, required this.spaceId});
  

@override final  Uint8List spaceKey;
@override final  String spaceId;

/// Create a copy of SpaceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpaceStateCopyWith<_SpaceState> get copyWith => __$SpaceStateCopyWithImpl<_SpaceState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpaceState&&const DeepCollectionEquality().equals(other.spaceKey, spaceKey)&&(identical(other.spaceId, spaceId) || other.spaceId == spaceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(spaceKey),spaceId);
}

@override
String toString() {
    return 'SpaceState(spaceKey: $spaceKey, spaceId: $spaceId)';
}


}

/// @nodoc
abstract mixin class _$SpaceStateCopyWith<$Res> implements $SpaceStateCopyWith<$Res> {
  factory _$SpaceStateCopyWith(_SpaceState value, $Res Function(_SpaceState) _then) = __$SpaceStateCopyWithImpl;
@override @useResult
$Res call({
 Uint8List spaceKey, String spaceId
});




}
/// @nodoc
class __$SpaceStateCopyWithImpl<$Res>
    implements _$SpaceStateCopyWith<$Res> {
  __$SpaceStateCopyWithImpl(this._self, this._then);

  final _SpaceState _self;
  final $Res Function(_SpaceState) _then;

/// Create a copy of SpaceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spaceKey = null,Object? spaceId = null,}) {
  return _then(_SpaceState(
spaceKey: null == spaceKey ? _self.spaceKey : spaceKey // ignore: cast_nullable_to_non_nullable
as Uint8List,spaceId: null == spaceId ? _self.spaceId : spaceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
