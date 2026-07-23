import 'dart:async';

import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/sign_up_form_state_notifier.dart';
import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/sign_up_form_state.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthService extends Mock implements AuthService {}

class FakeUsernameStateNotifier extends UsernameStateNotifier {
  final bool? initialState;

  FakeUsernameStateNotifier({this.initialState});

  @override
  FutureOr<bool?> build() {
    return initialState;
  }

  void emit(AsyncValue<bool?> value) {
    state = value;
  }
}

void main() {
  late MockAuthService mockAuthService;
  late FakeUsernameStateNotifier mockUsernameStateNotifier;
  setUp(() {
    mockAuthService = MockAuthService();
    mockUsernameStateNotifier = FakeUsernameStateNotifier(initialState: null);
  });
  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [
        supabaseAuthServiceProvider.overrideWithValue(mockAuthService),
        usernameStateProvider.overrideWith(() => mockUsernameStateNotifier),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('Invalid inputs tests', () {
    test('assert state with invalid input', () {
      final container = createContainer();
      final notifier = container.read(signUpFormStateProvider.notifier);

      notifier.onEmailChanged('invalid-email');
      notifier.onPasswordChanged('123');
      notifier.onUsernameChanged('ab');
      notifier.onConfirmPasswordChanged('1234');

      final state = container.read(signUpFormStateProvider);
      final expectedState = const SignUpFormState(
        email: 'invalid-email',
        emailError: ValidatorMessages.invalidEmail,
        password: '123',
        passwordError: ValidatorMessages.invalidPassword,
        confirmPassword: '1234',
        confirmPasswordError: ValidatorMessages.passwordMismatch,
        username: 'ab',
        usernameError: ValidatorMessages.invalidUsername,
        isLoading: false,
        generalError: null,
      );
      expect(state, expectedState);
    });
    test('submit with invalid input should not call signUp', () async {
      final container = createContainer();
      when(
        () => mockAuthService.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
          username: any(named: 'username'),
        ),
      ).thenAnswer((_) async => Success(null));
      final notifier = container.read(signUpFormStateProvider.notifier);

      notifier.onEmailChanged('invalid-email');
      notifier.onPasswordChanged('123');
      notifier.onUsernameChanged('ab');
      notifier.onConfirmPasswordChanged('1234');

      notifier.submit();

      verifyNever(
        () => mockAuthService.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
          username: any(named: 'username'),
        ),
      );
    });
  });

  group('Valid inputs tests', () {
    test('assert state with valid input', () {
      fakeAsync((async) {
        final container = createContainer();
        container.listen(signUpFormStateProvider, (_, _) {});
        when(
          () => mockAuthService.signInWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => Success(null));
        final notifier = container.read(signUpFormStateProvider.notifier);

        notifier.onEmailChanged('test@example.com');
        notifier.onPasswordChanged('validPassword123');
        notifier.onUsernameChanged('validUsername');
        notifier.onConfirmPasswordChanged('validPassword123');
        async.elapse(const Duration(milliseconds: 500));
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));

        final state = container.read(signUpFormStateProvider);
        final expectedState = const SignUpFormState(
          email: 'test@example.com',
          emailError: null,
          password: 'validPassword123',
          passwordError: null,
          confirmPassword: 'validPassword123',
          confirmPasswordError: null,
          username: 'validUsername',
          usernameState: UsernameState.available,
          usernameError: null,
          isLoading: false,
          generalError: null,
        );
        expect(state, expectedState);
      });
    });
    test('test loading state during submit', () {
      fakeAsync((async) {
        final container = createContainer();
        container.listen(signUpFormStateProvider, (_, _) {});
        when(
          () => mockAuthService.signUpWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
            username: any(named: 'username'),
          ),
        ).thenAnswer((_) async {
          Future.delayed(const Duration(seconds: 1));
          return Success(null);
        });
        final notifier = container.read(signUpFormStateProvider.notifier);

        notifier.onEmailChanged('test@example.com');
        notifier.onPasswordChanged('validPassword123');
        notifier.onUsernameChanged('validUsername');
        notifier.onConfirmPasswordChanged('validPassword123');
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));
        notifier.submit();
        final state = container.read(signUpFormStateProvider);
        expect(state.isLoading, true);
        async.elapse(const Duration(seconds: 1));
        final stateAfter = container.read(signUpFormStateProvider);
        expect(stateAfter.isLoading, false);
      });
    });
    test('submit with valid input should call signUp', () async {
      fakeAsync((async) {
        final container = createContainer();
        when(
          () => mockAuthService.signUpWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
            username: any(named: 'username'),
          ),
        ).thenAnswer((_) async => Success(null));
        final notifier = container.read(signUpFormStateProvider.notifier);

        notifier.onEmailChanged('test@example.com');
        notifier.onPasswordChanged('password123');
        notifier.onUsernameChanged('testuser');
        notifier.onConfirmPasswordChanged('password123');
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));

        notifier.submit();
        verify(
          () => mockAuthService.signUpWithEmail(
            email: 'test@example.com',
            password: 'password123',
            username: 'testuser',
          ),
        );
      });
    });
    test('failure during submit should set generalError', () async {
      fakeAsync((async) async{
        final container = createContainer();
        when(
          () => mockAuthService.signUpWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
            username: any(named: 'username'),
          ),
        ).thenAnswer((_) async => Failure('Sign up failed'));
        final notifier = container.read(signUpFormStateProvider.notifier);

        notifier.onEmailChanged('test@example.com');
        notifier.onPasswordChanged('password123');
        notifier.onUsernameChanged('testuser');
        notifier.onConfirmPasswordChanged('password123');
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));


        await notifier.submit();
        var state = container.read(signUpFormStateProvider);
        expect(state.generalError, 'Sign up failed');
      });
    });
  });

  test('response to username state', () async {
    fakeAsync((async) {
      final container = createContainer();
      when(
        () => mockAuthService.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
          username: any(named: 'username'),
        ),
      ).thenAnswer((_) async => Success(null));
      final notifier = container.read(signUpFormStateProvider.notifier);
      notifier.onEmailChanged('test@example.com');
      notifier.onPasswordChanged('password123');
      notifier.onUsernameChanged('testuser');
      notifier.onConfirmPasswordChanged('password123');

      // Simulate username state as unavailable
      mockUsernameStateNotifier.emit(const AsyncValue.data(false));
      notifier.submit();
      var state = container.read(signUpFormStateProvider);
      expect(state.usernameState, UsernameState.unavailable);
      expect(state.usernameError, ValidatorMessages.usernameUnavailable);
      // Simulate username state as loading
      mockUsernameStateNotifier.emit(const AsyncLoading());
      notifier.submit();
      state = container.read(signUpFormStateProvider);
      expect(state.usernameState, UsernameState.checking);
      expect(state.usernameError, null);
      // Simulate username state as error
      mockUsernameStateNotifier.emit(
        const AsyncError('Username is not available', StackTrace.empty),
      );
      notifier.submit();
      state = container.read(signUpFormStateProvider);
      expect(state.usernameState, UsernameState.error);
      expect(state.usernameError, ValidatorMessages.unexpectedError);
      verifyNever(
        () => mockAuthService.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
          username: any(named: 'username'),
        ),
      );
      // Simulate username state as available
      mockUsernameStateNotifier.emit(const AsyncValue.data(true));
      notifier.submit();
      state = container.read(signUpFormStateProvider);
      expect(state.usernameState, UsernameState.available);
      expect(state.usernameError, null);
      verify(
        () => mockAuthService.signUpWithEmail(
          email: 'test@example.com',
          password: 'password123',
          username: 'testuser',
        ),
      );
    });
  });
}
