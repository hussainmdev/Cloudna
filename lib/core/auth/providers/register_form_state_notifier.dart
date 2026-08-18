import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/register_form_state.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/providers/crypto_state_provider.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/shared/utils/validator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_form_state_notifier.g.dart';

@riverpod
class RegisterFormStateNotifier extends _$RegisterFormStateNotifier {
  @override
  RegisterFormState build() {
    ref.listen(usernameStateProvider, (previous, next) {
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
    });
    return RegisterFormState();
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

  bool get isFormValid {
    final passwordError = Validator.validatePassword(state.password);
    final confirmPasswordError = Validator.validateConfirmPassword(
      state.password,
      state.confirmPassword,
    );
    return state.usernameState == UsernameState.available &&
        passwordError == null &&
        confirmPasswordError == null;
  }

  Future<void> submit() async {
    if (!isFormValid) {
      return;
    }
    state = state.copyWith(isLoading: true, generalError: null);
    print(state.isLoading);
    final publicKeyBase64 = await ref
        .read(cryptoStateProvider.notifier)
        .getPublicKeyBase64;
    if (publicKeyBase64 == null) {
      state = state.copyWith(
        isLoading: false,
        generalError: 'error in key generation',
      );
      return;
    }
    final service = ref.read(supabaseAuthServiceProvider);
    final result = await service.register(
      password: state.password!,
      username: state.username!,
      publicKeyBase64: publicKeyBase64,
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
