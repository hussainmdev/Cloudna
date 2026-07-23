// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpFormState {

 String? get name; String? get username; String? get email; String? get password; String? get confirmPassword; UsernameState get usernameState; bool get isLoading; String? get emailError; String? get usernameError; String? get passwordError; String? get confirmPasswordError; String? get generalError;
/// Create a copy of SignUpFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpFormStateCopyWith<SignUpFormState> get copyWith => _$SignUpFormStateCopyWithImpl<SignUpFormState>(this as SignUpFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpFormState&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.usernameState, usernameState) || other.usernameState == usernameState)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.emailError, emailError) || other.emailError == emailError)&&(identical(other.usernameError, usernameError) || other.usernameError == usernameError)&&(identical(other.passwordError, passwordError) || other.passwordError == passwordError)&&(identical(other.confirmPasswordError, confirmPasswordError) || other.confirmPasswordError == confirmPasswordError)&&(identical(other.generalError, generalError) || other.generalError == generalError));
}


@override
int get hashCode => Object.hash(runtimeType,name,username,email,password,confirmPassword,usernameState,isLoading,emailError,usernameError,passwordError,confirmPasswordError,generalError);

@override
String toString() {
  return 'SignUpFormState(name: $name, username: $username, email: $email, password: $password, confirmPassword: $confirmPassword, usernameState: $usernameState, isLoading: $isLoading, emailError: $emailError, usernameError: $usernameError, passwordError: $passwordError, confirmPasswordError: $confirmPasswordError, generalError: $generalError)';
}


}

/// @nodoc
abstract mixin class $SignUpFormStateCopyWith<$Res>  {
  factory $SignUpFormStateCopyWith(SignUpFormState value, $Res Function(SignUpFormState) _then) = _$SignUpFormStateCopyWithImpl;
@useResult
$Res call({
 String? name, String? username, String? email, String? password, String? confirmPassword, UsernameState usernameState, bool isLoading, String? emailError, String? usernameError, String? passwordError, String? confirmPasswordError, String? generalError
});




}
/// @nodoc
class _$SignUpFormStateCopyWithImpl<$Res>
    implements $SignUpFormStateCopyWith<$Res> {
  _$SignUpFormStateCopyWithImpl(this._self, this._then);

  final SignUpFormState _self;
  final $Res Function(SignUpFormState) _then;

/// Create a copy of SignUpFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? username = freezed,Object? email = freezed,Object? password = freezed,Object? confirmPassword = freezed,Object? usernameState = null,Object? isLoading = null,Object? emailError = freezed,Object? usernameError = freezed,Object? passwordError = freezed,Object? confirmPasswordError = freezed,Object? generalError = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,confirmPassword: freezed == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String?,usernameState: null == usernameState ? _self.usernameState : usernameState // ignore: cast_nullable_to_non_nullable
as UsernameState,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,emailError: freezed == emailError ? _self.emailError : emailError // ignore: cast_nullable_to_non_nullable
as String?,usernameError: freezed == usernameError ? _self.usernameError : usernameError // ignore: cast_nullable_to_non_nullable
as String?,passwordError: freezed == passwordError ? _self.passwordError : passwordError // ignore: cast_nullable_to_non_nullable
as String?,confirmPasswordError: freezed == confirmPasswordError ? _self.confirmPasswordError : confirmPasswordError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignUpFormState].
extension SignUpFormStatePatterns on SignUpFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpFormState value)  $default,){
final _that = this;
switch (_that) {
case _SignUpFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpFormState value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? username,  String? email,  String? password,  String? confirmPassword,  UsernameState usernameState,  bool isLoading,  String? emailError,  String? usernameError,  String? passwordError,  String? confirmPasswordError,  String? generalError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpFormState() when $default != null:
return $default(_that.name,_that.username,_that.email,_that.password,_that.confirmPassword,_that.usernameState,_that.isLoading,_that.emailError,_that.usernameError,_that.passwordError,_that.confirmPasswordError,_that.generalError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? username,  String? email,  String? password,  String? confirmPassword,  UsernameState usernameState,  bool isLoading,  String? emailError,  String? usernameError,  String? passwordError,  String? confirmPasswordError,  String? generalError)  $default,) {final _that = this;
switch (_that) {
case _SignUpFormState():
return $default(_that.name,_that.username,_that.email,_that.password,_that.confirmPassword,_that.usernameState,_that.isLoading,_that.emailError,_that.usernameError,_that.passwordError,_that.confirmPasswordError,_that.generalError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? username,  String? email,  String? password,  String? confirmPassword,  UsernameState usernameState,  bool isLoading,  String? emailError,  String? usernameError,  String? passwordError,  String? confirmPasswordError,  String? generalError)?  $default,) {final _that = this;
switch (_that) {
case _SignUpFormState() when $default != null:
return $default(_that.name,_that.username,_that.email,_that.password,_that.confirmPassword,_that.usernameState,_that.isLoading,_that.emailError,_that.usernameError,_that.passwordError,_that.confirmPasswordError,_that.generalError);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpFormState implements SignUpFormState {
  const _SignUpFormState({this.name, this.username, this.email, this.password, this.confirmPassword, this.usernameState = UsernameState.initial, this.isLoading = false, this.emailError, this.usernameError, this.passwordError, this.confirmPasswordError, this.generalError});
  

@override final  String? name;
@override final  String? username;
@override final  String? email;
@override final  String? password;
@override final  String? confirmPassword;
@override@JsonKey() final  UsernameState usernameState;
@override@JsonKey() final  bool isLoading;
@override final  String? emailError;
@override final  String? usernameError;
@override final  String? passwordError;
@override final  String? confirmPasswordError;
@override final  String? generalError;

/// Create a copy of SignUpFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpFormStateCopyWith<_SignUpFormState> get copyWith => __$SignUpFormStateCopyWithImpl<_SignUpFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpFormState&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.usernameState, usernameState) || other.usernameState == usernameState)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.emailError, emailError) || other.emailError == emailError)&&(identical(other.usernameError, usernameError) || other.usernameError == usernameError)&&(identical(other.passwordError, passwordError) || other.passwordError == passwordError)&&(identical(other.confirmPasswordError, confirmPasswordError) || other.confirmPasswordError == confirmPasswordError)&&(identical(other.generalError, generalError) || other.generalError == generalError));
}


@override
int get hashCode => Object.hash(runtimeType,name,username,email,password,confirmPassword,usernameState,isLoading,emailError,usernameError,passwordError,confirmPasswordError,generalError);

@override
String toString() {
  return 'SignUpFormState(name: $name, username: $username, email: $email, password: $password, confirmPassword: $confirmPassword, usernameState: $usernameState, isLoading: $isLoading, emailError: $emailError, usernameError: $usernameError, passwordError: $passwordError, confirmPasswordError: $confirmPasswordError, generalError: $generalError)';
}


}

/// @nodoc
abstract mixin class _$SignUpFormStateCopyWith<$Res> implements $SignUpFormStateCopyWith<$Res> {
  factory _$SignUpFormStateCopyWith(_SignUpFormState value, $Res Function(_SignUpFormState) _then) = __$SignUpFormStateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? username, String? email, String? password, String? confirmPassword, UsernameState usernameState, bool isLoading, String? emailError, String? usernameError, String? passwordError, String? confirmPasswordError, String? generalError
});




}
/// @nodoc
class __$SignUpFormStateCopyWithImpl<$Res>
    implements _$SignUpFormStateCopyWith<$Res> {
  __$SignUpFormStateCopyWithImpl(this._self, this._then);

  final _SignUpFormState _self;
  final $Res Function(_SignUpFormState) _then;

/// Create a copy of SignUpFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? username = freezed,Object? email = freezed,Object? password = freezed,Object? confirmPassword = freezed,Object? usernameState = null,Object? isLoading = null,Object? emailError = freezed,Object? usernameError = freezed,Object? passwordError = freezed,Object? confirmPasswordError = freezed,Object? generalError = freezed,}) {
  return _then(_SignUpFormState(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,confirmPassword: freezed == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String?,usernameState: null == usernameState ? _self.usernameState : usernameState // ignore: cast_nullable_to_non_nullable
as UsernameState,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,emailError: freezed == emailError ? _self.emailError : emailError // ignore: cast_nullable_to_non_nullable
as String?,usernameError: freezed == usernameError ? _self.usernameError : usernameError // ignore: cast_nullable_to_non_nullable
as String?,passwordError: freezed == passwordError ? _self.passwordError : passwordError // ignore: cast_nullable_to_non_nullable
as String?,confirmPasswordError: freezed == confirmPasswordError ? _self.confirmPasswordError : confirmPasswordError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
