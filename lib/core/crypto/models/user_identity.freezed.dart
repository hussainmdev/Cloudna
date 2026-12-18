// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_identity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserIdentity {

 String get phrase; String get userTag; String get generatedPassword; String get publicKeyBase64; String get privateKeyBase64;
/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserIdentityCopyWith<UserIdentity> get copyWith => _$UserIdentityCopyWithImpl<UserIdentity>(this as UserIdentity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserIdentity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserIdentity&&(identical(other.phrase, _this.phrase) || other.phrase == _this.phrase)&&(identical(other.userTag, _this.userTag) || other.userTag == _this.userTag)&&(identical(other.generatedPassword, _this.generatedPassword) || other.generatedPassword == _this.generatedPassword)&&(identical(other.publicKeyBase64, _this.publicKeyBase64) || other.publicKeyBase64 == _this.publicKeyBase64)&&(identical(other.privateKeyBase64, _this.privateKeyBase64) || other.privateKeyBase64 == _this.privateKeyBase64));
}


@override
int get hashCode {
  final _this = this as UserIdentity;
  return Object.hash(runtimeType,_this.phrase,_this.userTag,_this.generatedPassword,_this.publicKeyBase64,_this.privateKeyBase64);
}

@override
String toString() {
  final _this = this as UserIdentity;
  return 'UserIdentity(phrase: ${_this.phrase}, userTag: ${_this.userTag}, generatedPassword: ${_this.generatedPassword}, publicKeyBase64: ${_this.publicKeyBase64}, privateKeyBase64: ${_this.privateKeyBase64})';
}


}

/// @nodoc
abstract mixin class $UserIdentityCopyWith<$Res>  {
  factory $UserIdentityCopyWith(UserIdentity value, $Res Function(UserIdentity) _then) = _$UserIdentityCopyWithImpl;
@useResult
$Res call({
 String phrase, String userTag, String generatedPassword, String publicKeyBase64, String privateKeyBase64
});




}
/// @nodoc
class _$UserIdentityCopyWithImpl<$Res>
    implements $UserIdentityCopyWith<$Res> {
  _$UserIdentityCopyWithImpl(this._self, this._then);

  final UserIdentity _self;
  final $Res Function(UserIdentity) _then;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phrase = null,Object? userTag = null,Object? generatedPassword = null,Object? publicKeyBase64 = null,Object? privateKeyBase64 = null,}) {
  return _then(UserIdentity(
phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as String,userTag: null == userTag ? _self.userTag : userTag // ignore: cast_nullable_to_non_nullable
as String,generatedPassword: null == generatedPassword ? _self.generatedPassword : generatedPassword // ignore: cast_nullable_to_non_nullable
as String,publicKeyBase64: null == publicKeyBase64 ? _self.publicKeyBase64 : publicKeyBase64 // ignore: cast_nullable_to_non_nullable
as String,privateKeyBase64: null == privateKeyBase64 ? _self.privateKeyBase64 : privateKeyBase64 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserIdentity].
extension UserIdentityPatterns on UserIdentity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserIdentity value)  $default,){
final _that = this;
switch (_that) {
case _UserIdentity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phrase,  String userTag,  String generatedPassword,  String publicKeyBase64,  String privateKeyBase64)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that.phrase,_that.userTag,_that.generatedPassword,_that.publicKeyBase64,_that.privateKeyBase64);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phrase,  String userTag,  String generatedPassword,  String publicKeyBase64,  String privateKeyBase64)  $default,) {final _that = this;
switch (_that) {
case _UserIdentity():
return $default(_that.phrase,_that.userTag,_that.generatedPassword,_that.publicKeyBase64,_that.privateKeyBase64);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phrase,  String userTag,  String generatedPassword,  String publicKeyBase64,  String privateKeyBase64)?  $default,) {final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that.phrase,_that.userTag,_that.generatedPassword,_that.publicKeyBase64,_that.privateKeyBase64);case _:
  return null;

}
}

}

/// @nodoc


class _UserIdentity extends UserIdentity {
  const _UserIdentity({required this.phrase, required this.userTag, required this.generatedPassword, required this.publicKeyBase64, required this.privateKeyBase64}): super._();
  

@override final  String phrase;
@override final  String userTag;
@override final  String generatedPassword;
@override final  String publicKeyBase64;
@override final  String privateKeyBase64;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserIdentityCopyWith<_UserIdentity> get copyWith => __$UserIdentityCopyWithImpl<_UserIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserIdentity&&(identical(other.phrase, phrase) || other.phrase == phrase)&&(identical(other.userTag, userTag) || other.userTag == userTag)&&(identical(other.generatedPassword, generatedPassword) || other.generatedPassword == generatedPassword)&&(identical(other.publicKeyBase64, publicKeyBase64) || other.publicKeyBase64 == publicKeyBase64)&&(identical(other.privateKeyBase64, privateKeyBase64) || other.privateKeyBase64 == privateKeyBase64));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phrase,userTag,generatedPassword,publicKeyBase64,privateKeyBase64);
}

@override
String toString() {
    return 'UserIdentity(phrase: $phrase, userTag: $userTag, generatedPassword: $generatedPassword, publicKeyBase64: $publicKeyBase64, privateKeyBase64: $privateKeyBase64)';
}


}

/// @nodoc
abstract mixin class _$UserIdentityCopyWith<$Res> implements $UserIdentityCopyWith<$Res> {
  factory _$UserIdentityCopyWith(_UserIdentity value, $Res Function(_UserIdentity) _then) = __$UserIdentityCopyWithImpl;
@override @useResult
$Res call({
 String phrase, String userTag, String generatedPassword, String publicKeyBase64, String privateKeyBase64
});




}
/// @nodoc
class __$UserIdentityCopyWithImpl<$Res>
    implements _$UserIdentityCopyWith<$Res> {
  __$UserIdentityCopyWithImpl(this._self, this._then);

  final _UserIdentity _self;
  final $Res Function(_UserIdentity) _then;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phrase = null,Object? userTag = null,Object? generatedPassword = null,Object? publicKeyBase64 = null,Object? privateKeyBase64 = null,}) {
  return _then(_UserIdentity(
phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as String,userTag: null == userTag ? _self.userTag : userTag // ignore: cast_nullable_to_non_nullable
as String,generatedPassword: null == generatedPassword ? _self.generatedPassword : generatedPassword // ignore: cast_nullable_to_non_nullable
as String,publicKeyBase64: null == publicKeyBase64 ? _self.publicKeyBase64 : publicKeyBase64 // ignore: cast_nullable_to_non_nullable
as String,privateKeyBase64: null == privateKeyBase64 ? _self.privateKeyBase64 : privateKeyBase64 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
