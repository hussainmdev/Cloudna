// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crypto_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CryptoState {

 Mnemonic? get mnemonic; SimpleKeyPair? get keyPair;
/// Create a copy of CryptoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CryptoStateCopyWith<CryptoState> get copyWith => _$CryptoStateCopyWithImpl<CryptoState>(this as CryptoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CryptoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CryptoState&&(identical(other.mnemonic, _this.mnemonic) || other.mnemonic == _this.mnemonic)&&(identical(other.keyPair, _this.keyPair) || other.keyPair == _this.keyPair));
}


@override
int get hashCode {
  final _this = this as CryptoState;
  return Object.hash(runtimeType,_this.mnemonic,_this.keyPair);
}

@override
String toString() {
  final _this = this as CryptoState;
  return 'CryptoState(mnemonic: ${_this.mnemonic}, keyPair: ${_this.keyPair})';
}


}

/// @nodoc
abstract mixin class $CryptoStateCopyWith<$Res>  {
  factory $CryptoStateCopyWith(CryptoState value, $Res Function(CryptoState) _then) = _$CryptoStateCopyWithImpl;
@useResult
$Res call({
 Mnemonic? mnemonic, SimpleKeyPair? keyPair
});




}
/// @nodoc
class _$CryptoStateCopyWithImpl<$Res>
    implements $CryptoStateCopyWith<$Res> {
  _$CryptoStateCopyWithImpl(this._self, this._then);

  final CryptoState _self;
  final $Res Function(CryptoState) _then;

/// Create a copy of CryptoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mnemonic = freezed,Object? keyPair = freezed,}) {
  return _then(CryptoState(
mnemonic: freezed == mnemonic ? _self.mnemonic : mnemonic // ignore: cast_nullable_to_non_nullable
as Mnemonic?,keyPair: freezed == keyPair ? _self.keyPair : keyPair // ignore: cast_nullable_to_non_nullable
as SimpleKeyPair?,
  ));
}

}


/// Adds pattern-matching-related methods to [CryptoState].
extension CryptoStatePatterns on CryptoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CryptoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CryptoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CryptoState value)  $default,){
final _that = this;
switch (_that) {
case _CryptoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CryptoState value)?  $default,){
final _that = this;
switch (_that) {
case _CryptoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Mnemonic? mnemonic,  SimpleKeyPair? keyPair)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CryptoState() when $default != null:
return $default(_that.mnemonic,_that.keyPair);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Mnemonic? mnemonic,  SimpleKeyPair? keyPair)  $default,) {final _that = this;
switch (_that) {
case _CryptoState():
return $default(_that.mnemonic,_that.keyPair);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Mnemonic? mnemonic,  SimpleKeyPair? keyPair)?  $default,) {final _that = this;
switch (_that) {
case _CryptoState() when $default != null:
return $default(_that.mnemonic,_that.keyPair);case _:
  return null;

}
}

}

/// @nodoc


class _CryptoState extends CryptoState {
  const _CryptoState({this.mnemonic, this.keyPair}): super._();
  

@override final  Mnemonic? mnemonic;
@override final  SimpleKeyPair? keyPair;

/// Create a copy of CryptoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CryptoStateCopyWith<_CryptoState> get copyWith => __$CryptoStateCopyWithImpl<_CryptoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CryptoState&&(identical(other.mnemonic, mnemonic) || other.mnemonic == mnemonic)&&(identical(other.keyPair, keyPair) || other.keyPair == keyPair));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mnemonic,keyPair);
}

@override
String toString() {
    return 'CryptoState(mnemonic: $mnemonic, keyPair: $keyPair)';
}


}

/// @nodoc
abstract mixin class _$CryptoStateCopyWith<$Res> implements $CryptoStateCopyWith<$Res> {
  factory _$CryptoStateCopyWith(_CryptoState value, $Res Function(_CryptoState) _then) = __$CryptoStateCopyWithImpl;
@override @useResult
$Res call({
 Mnemonic? mnemonic, SimpleKeyPair? keyPair
});




}
/// @nodoc
class __$CryptoStateCopyWithImpl<$Res>
    implements _$CryptoStateCopyWith<$Res> {
  __$CryptoStateCopyWithImpl(this._self, this._then);

  final _CryptoState _self;
  final $Res Function(_CryptoState) _then;

/// Create a copy of CryptoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mnemonic = freezed,Object? keyPair = freezed,}) {
  return _then(_CryptoState(
mnemonic: freezed == mnemonic ? _self.mnemonic : mnemonic // ignore: cast_nullable_to_non_nullable
as Mnemonic?,keyPair: freezed == keyPair ? _self.keyPair : keyPair // ignore: cast_nullable_to_non_nullable
as SimpleKeyPair?,
  ));
}


}

// dart format on
