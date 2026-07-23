import 'dart:async';

import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

import 'package:cloudna/core/auth/providers/login_form_state_notifier.dart';
import 'package:cloudna/core/auth/states/login_form_state.dart';

class MockSupabaseAuthService extends Mock implements AuthService {}

void main() {
  late MockSupabaseAuthService mockSupabaseAuthService;
  setUp(() {
    mockSupabaseAuthService = MockSupabaseAuthService();
  });
  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [
        supabaseAuthServiceProvider.overrideWithValue(mockSupabaseAuthService),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('Invalid input tests', () {
    test('assert state with invalid input', () {
      final container = createContainer();
      final notifier = container.read(loginFormStateProvider.notifier);

      notifier.onEmailChanged('invalid-email');
      notifier.onPasswordChanged('123');

      final state = container.read(loginFormStateProvider);
      final expectedState = const LoginFormState(
        email: 'invalid-email',
        emailError: ValidatorMessages.invalidEmail,
        password: '123',
        passwordError: ValidatorMessages.invalidPassword,
        isLoading: false,
        generalError: null,
      );
      expect(state, expectedState);
    });
    test('submit with invalid input does not call auth service', () async {
      final container = createContainer();
      final notifier = container.read(loginFormStateProvider.notifier);

      notifier.onEmailChanged('invalid-email');
      notifier.onPasswordChanged('123');

      await notifier.submit();

      verifyNever(
        () => mockSupabaseAuthService.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      );
    });
  });

  group('Valid input tests', () {
    test('assert state with valid input', () {
      final container = createContainer();
      final notifier = container.read(loginFormStateProvider.notifier);

      notifier.onEmailChanged('valid-email@example.com');
      notifier.onPasswordChanged('valid-password');

      final state = container.read(loginFormStateProvider);
      final expectedState = const LoginFormState(
        email: 'valid-email@example.com',
        emailError: null,
        password: 'valid-password',
        passwordError: null,
        isLoading: false,
        generalError: null,
      );
      expect(state, expectedState);
    });
    test('submit with valid input calls auth service', () async {
      final container = createContainer();
      final notifier = container.read(loginFormStateProvider.notifier);

      notifier.onEmailChanged('valid-email@example.com');
      notifier.onPasswordChanged('valid-password');

      when(
        () => mockSupabaseAuthService.signInWithEmail(
          email: 'valid-email@example.com',
          password: 'valid-password',
        ),
      ).thenAnswer((_) => Future.value(Success(null)));

      await notifier.submit();

      verify(
        () => mockSupabaseAuthService.signInWithEmail(
          email: 'valid-email@example.com',
          password: 'valid-password',
        ),
      );
    });
    test('test loading state during submit', () async {
      final container = createContainer();
      final notifier = container.read(loginFormStateProvider.notifier);
      final completer = Completer<Result<void, Object>>();

      when(
        () => mockSupabaseAuthService.signInWithEmail(
          email: 'valid-email@example.com',
          password: 'valid-password',
        ),
      ).thenAnswer((_) => completer.future);

      notifier.onEmailChanged('valid-email@example.com');
      notifier.onPasswordChanged('valid-password');
      final submitFuture = notifier.submit();
      var state = container.read(loginFormStateProvider);
      expect(state.isLoading, true);
      completer.complete(Success<void, Object>(null));
      await submitFuture;
      state = container.read(loginFormStateProvider);
      expect(state.isLoading, false);
    });
    test(
      'submit with valid input and auth service failure sets generalError',
      () async {
        final container = createContainer();
        final notifier = container.read(loginFormStateProvider.notifier);
        notifier.onEmailChanged('valid-email@example.com');
        notifier.onPasswordChanged('valid-password');
        when(
          () => mockSupabaseAuthService.signInWithEmail(
            email: 'valid-email@example.com',
            password: 'valid-password',
          ),
        ).thenAnswer(
          (_) => Future.value(Failure(Exception('Auth service failure'))),
        );

        await notifier.submit();

        final state = container.read(loginFormStateProvider);
        expect(
          state.generalError,
          Exception('Auth service failure').toString(),
        );
      },
    );
  });
}
