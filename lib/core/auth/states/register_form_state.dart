import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_form_state.freezed.dart';

@freezed
abstract class RegisterFormState with _$RegisterFormState {
  const factory RegisterFormState({
    String? username,
    String? password,
    String? confirmPassword,
    @Default(UsernameState.initial) UsernameState usernameState,
    @Default(false) bool isLoading,
    String? usernameError,
    String? passwordError,
    String? confirmPasswordError,
    String? generalError,
  }) = _SignUpFormState;

}