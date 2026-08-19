import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/auth/states/register_form_state.dart';
import 'package:cloudna/core/auth/use-cases/register_with_identity_use_case.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_form_state_notifier.g.dart';

@riverpod
class RegisterFormStateNotifier extends _$RegisterFormStateNotifier {
  @override
  RegisterFormState build() {
    ref.listen(usernameStateProvider, _handleUsernameStateChange);
    return RegisterFormState();
  }

  void _handleUsernameStateChange(
    AsyncValue<bool?>? _,
    AsyncValue<bool?> next,
  ) {
    String? usernameError;
    final usernameState = next.when(
      data: (data) {
        if (data == null) {
          return UsernameState.initial;
        } else if (data) {
          return UsernameState.available;
        } else {
          usernameError = ValidatorMessages.usernameUnavailable;
          return UsernameState.unavailable;
        }
      },
      error: (error, _) {
        usernameError = ValidatorMessages.unexpectedError;
        return UsernameState.error;
      },
      loading: () => UsernameState.checking,
    );
    state = state.copyWith(
      usernameState: usernameState,
      usernameError: usernameError,
    );
  }

  void onUsernameChanged(String? username) {
    final usernameError = Validator.validateUsername(username);
    if (usernameError == null) {
      ref.read(usernameStateProvider.notifier).onUsernameChanged(username!);
    }
    state = state.copyWith(username: username, usernameError: usernameError);
  }

  void onPasswordChanged(String? password) {
    final passwordError = Validator.validatePassword(password);
    state = state.copyWith(password: password, passwordError: passwordError);
  }

  void onConfirmPasswordChanged(String? confirmPassword) {
    final confirmPasswordError = Validator.validateConfirmPassword(
      state.password,
      confirmPassword,
    );
    state = state.copyWith(
      confirmPassword: confirmPassword,
      confirmPasswordError: confirmPasswordError,
    );
  }

  bool get _isFormValid {
    final passwordError = Validator.validatePassword(state.password);
    final confirmPasswordError = Validator.validateConfirmPassword(
      state.password,
      state.confirmPassword,
    );
    return state.usernameState == UsernameState.available &&
        passwordError == null &&
        confirmPasswordError == null;
  }

  // returns the 12 words recovery phrase on success
  Future<String?> submit() async {
    if (!_isFormValid) {
      return null;
    }
    state = state.copyWith(isLoading: true, generalError: null);
    final phraseResult = await ref
        .read(registerWithIdentityUseCaseProvider)
        .call(state.username!, state.password!);
    switch (phraseResult) {
      case Success<String, Object>():
        state = state.copyWith(isLoading: false);
        return phraseResult.data;
      case Failure<String, Object>():
        state = state.copyWith(
          isLoading: false,
          generalError: phraseResult.error.toString(),
        );
        return null;
    }
  }
}
