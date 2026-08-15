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

  void onUsernameChanged(String? username) {
    final usernameError = Validator.validateUsername(username);
    state = state.copyWith(username: username, usernameError: usernameError);
  }

  void onPasswordChanged(String? password) {
    final passwordError = Validator.validatePassword(password);
    state = state.copyWith(password: password, passwordError: passwordError);
  }

  bool get isFormValid {
    final usernameError = Validator.validateUsername(state.username);
    final passwordError = Validator.validatePassword(state.password);
    state = state.copyWith(usernameError: usernameError, passwordError: passwordError);
    return usernameError == null && passwordError == null;
  }

  Future<void> submit() async {
    if (!isFormValid) {
      return;
    }
    state = state.copyWith(isLoading: true, generalError: null);
    final repo = ref.read(supabaseAuthServiceProvider);
    final result = await repo.logIn(
      username: state.username!,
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
