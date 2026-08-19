import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/register_form_state.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/models/app_key_pair.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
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
          usernameError = error.toString();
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
    state = state.copyWith(
      username: username,
    );
    ref.read(usernameStateProvider.notifier).onUsernameChanged(username!);
  }

  void onPasswordChanged(String? password) {
    final passwordError = Validator.validatePassword(password);
    final confirmPasswordError = Validator.validateConfirmPassword(
      password,
      state.confirmPassword,
    );
    state = state.copyWith(password: password, passwordError: passwordError, confirmPasswordError: confirmPasswordError);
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
    final usernameError = Validator.validateUsername(state.username);
    state = state.copyWith(
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
      usernameError: usernameError,
    );
    return state.usernameState == UsernameState.available &&
        usernameError == null &&
        passwordError == null &&
        confirmPasswordError == null;
  }

  // returns the 12 words recovery phrase on success;
  Future<String?> submit() async {
    if (!isFormValid) {
      return null;
    }
    state = state.copyWith(isLoading: true, generalError: null);
    final identityKeyRepo = ref.read(identityRepositoryProvider);
    final identityGenerationResult = await identityKeyRepo.generateIdentity();
    switch (identityGenerationResult) {
      case Success<(String, AppKeyPair), Object>():
        final (phrase, keyPair) = identityGenerationResult.data;
        final service = ref.read(supabaseAuthServiceProvider);
        final registrationResult = await service.register(
          password: state.password!,
          username: state.username!,
          publicKeyBase64: keyPair.publicKeyBase64,
        );
        switch (registrationResult) {
          case Success _:
            state = state.copyWith(isLoading: false, generalError: null);
            return phrase;
          case Failure failure:
            await identityKeyRepo.clearIdentity();
            state = state.copyWith(
              isLoading: false,
              generalError: failure.error.toString(),
            );
            return null;
        }
      case Failure<(String, AppKeyPair), Object>():
        state = state.copyWith(
          isLoading: false,
          generalError: identityGenerationResult.error.toString(),
        );
        return null;
    }
  }
}
