import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/login_form_state.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_form_state_notifier.g.dart';

@riverpod
class LoginFormStateNotifier extends _$LoginFormStateNotifier {
  @override
  LoginFormState build() {
    return LoginFormState();
  }

  void onEmailChanged(String? email) {
    final emailError = Validator.validateEmail(email);
    state = state.copyWith(email: email, emailError: emailError);
  }

  void onPasswordChanged(String? password) {
    final passwordError = Validator.validatePassword(password);
    state = state.copyWith(password: password, passwordError: passwordError);
  }

  bool get isFormValid {
    final emailError = Validator.validateEmail(state.email);
    final passwordError = Validator.validatePassword(state.password);
    state = state.copyWith(emailError: emailError, passwordError: passwordError);
    return emailError == null && passwordError == null;
  }

  Future<void> submit() async {
    if (!isFormValid) {
      return;
    }
    state = state.copyWith(isLoading: true, generalError: null);
    final repo = ref.read(supabaseAuthServiceProvider);
    final result = await repo.signInWithEmail(
      email: state.email!,
      password: state.password!,
    );
    switch (result) {
      case Success _:
        state = state.copyWith(isLoading: false, generalError: null);
      case Failure failure:
        state = state.copyWith(
          isLoading: false,
          generalError: failure.error.toString(),
        );
    }
  }
}
