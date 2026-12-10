// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppAuthState {

 AuthStatus get status; AppUser? get user;
/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppAuthStateCopyWith<AppAuthState> get copyWith => _$AppAuthStateCopyWithImpl<AppAuthState>(this as AppAuthState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppAuthState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppAuthState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.user, _this.user) || other.user == _this.user));
}


@override
int get hashCode {
  final _this = this as AppAuthState;
  return Object.hash(runtimeType,_this.status,_this.user);
}

@override
String toString() {
  final _this = this as AppAuthState;
  return 'AppAuthState(status: ${_this.status}, user: ${_this.user})';
}


}

/// @nodoc
abstract mixin class $AppAuthStateCopyWith<$Res>  {
  factory $AppAuthStateCopyWith(AppAuthState value, $Res Function(AppAuthState) _then) = _$AppAuthStateCopyWithImpl;
@useResult
$Res call({
 AuthStatus status, AppUser? user
});


$AppUserCopyWith<$Res>? get user;

}
/// @nodoc
class _$AppAuthStateCopyWithImpl<$Res>
    implements $AppAuthStateCopyWith<$Res> {
  _$AppAuthStateCopyWithImpl(this._self, this._then);

  final AppAuthState _self;
  final $Res Function(AppAuthState) _then;

/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? user = freezed,}) {
  return _then(AppAuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser?,
  ));
}
/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppAuthState].
extension AppAuthStatePatterns on AppAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppAuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppAuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppAuthState value)  $default,){
final _that = this;
switch (_that) {
case _AppAuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppAuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AppAuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthStatus status,  AppUser? user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppAuthState() when $default != null:
return $default(_that.status,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthStatus status,  AppUser? user)  $default,) {final _that = this;
switch (_that) {
case _AppAuthState():
return $default(_that.status,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthStatus status,  AppUser? user)?  $default,) {final _that = this;
switch (_that) {
case _AppAuthState() when $default != null:
return $default(_that.status,_that.user);case _:
  return null;

}
}

}

/// @nodoc


class _AppAuthState implements AppAuthState {
  const _AppAuthState({required this.status, this.user});
  

@override final  AuthStatus status;
@override final  AppUser? user;

/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppAuthStateCopyWith<_AppAuthState> get copyWith => __$AppAuthStateCopyWithImpl<_AppAuthState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppAuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,user);
}

@override
String toString() {
    return 'AppAuthState(status: $status, user: $user)';
}


}

/// @nodoc
abstract mixin class _$AppAuthStateCopyWith<$Res> implements $AppAuthStateCopyWith<$Res> {
  factory _$AppAuthStateCopyWith(_AppAuthState value, $Res Function(_AppAuthState) _then) = __$AppAuthStateCopyWithImpl;
@override @useResult
$Res call({
 AuthStatus status, AppUser? user
});


@override $AppUserCopyWith<$Res>? get user;

}
/// @nodoc
class __$AppAuthStateCopyWithImpl<$Res>
    implements _$AppAuthStateCopyWith<$Res> {
  __$AppAuthStateCopyWithImpl(this._self, this._then);

  final _AppAuthState _self;
  final $Res Function(_AppAuthState) _then;

/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? user = freezed,}) {
  return _then(_AppAuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser?,
  ));
}

/// Create a copy of AppAuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
