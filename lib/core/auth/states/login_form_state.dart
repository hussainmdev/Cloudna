import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form_state.freezed.dart';

@freezed
abstract class LoginFormState with _$LoginFormState {
  const LoginFormState._();
  const factory LoginFormState({
    String? username,
    String? password,
    @Default(false) bool isLoading,
    String? usernameError,
    String? passwordError,
    String? generalError,
  }) = _LoginFormState;

}