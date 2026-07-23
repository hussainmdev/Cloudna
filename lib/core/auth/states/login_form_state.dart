import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form_state.freezed.dart';

@freezed
abstract class LoginFormState with _$LoginFormState {
  const LoginFormState._();
  const factory LoginFormState({
    String? email,
    String? password,
    @Default(false) bool isLoading,
    String? emailError,
    String? passwordError,
    String? generalError,
  }) = _LoginFormState;

}