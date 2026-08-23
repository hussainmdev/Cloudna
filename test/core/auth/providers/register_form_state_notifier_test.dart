import 'dart:async';
import 'dart:convert';

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/auth/enums/username_state.dart';
import 'package:cloudna/core/auth/providers/register_form_state_notifier.dart';
import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/register_form_state.dart';
import 'package:cloudna/core/constants/validator_messages.dart';
import 'package:cloudna/core/services/user_identity_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cryptography/cryptography.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthService extends Mock implements AuthService {}

class MockIdentityKeyService extends Mock implements IdentityKeyService {}

class FakeMnemonic extends Fake implements Mnemonic {}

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
  late X25519 x25519;
  late MockAuthService mockAuthService;
  late MockIdentityKeyService mockIdentityKeyService;
  late FakeUsernameStateNotifier mockUsernameStateNotifier;
  late String publicKeyBase64;
  setUpAll(() {
    registerFallbackValue(FakeMnemonic());
  });
  setUp(() async {
    mockAuthService = MockAuthService();
    mockIdentityKeyService = MockIdentityKeyService();
    mockUsernameStateNotifier = FakeUsernameStateNotifier(initialState: null);
    x25519 = X25519();
    final mnemonic = Mnemonic.generate(
      Language.english,
      length: MnemonicLength.words12,
    );
    final keyPair = await x25519.newKeyPair();
    when(() => mockIdentityKeyService.generateMnemonic()).thenReturn(mnemonic);
    when(
      () =>
          mockIdentityKeyService.generateAndStoreKeyPairFromMnemonic(mnemonic),
    ).thenAnswer((_) async => keyPair);
    publicKeyBase64 = base64Encode((await keyPair.extractPublicKey()).bytes);
  });
  ProviderContainer createContainer({UsernameState? usernameState}) {
    final container = ProviderContainer(
      overrides: [
        supabaseAuthServiceProvider.overrideWithValue(mockAuthService),
        usernameStateProvider.overrideWith(() => mockUsernameStateNotifier),
        identityKeyServiceProvider.overrideWithValue(mockIdentityKeyService),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('Invalid inputs tests', () {
    test('assert state with invalid input', () {
      final container = createContainer();
      final notifier = container.read(registerFormStateProvider.notifier);

      notifier.onPasswordChanged('123');
      notifier.onUsernameChanged('ab');
      notifier.onConfirmPasswordChanged('1234');

      final state = container.read(registerFormStateProvider);
      final expectedState = const RegisterFormState(
        username: 'ab',
        password: '123',
        passwordError: ValidatorMessages.invalidPassword,
        confirmPassword: '1234',
        confirmPasswordError: ValidatorMessages.passwordMismatch,
        usernameError: ValidatorMessages.invalidUsername,
      );
      expect(state, expectedState);
    });
    test('submit with invalid input should not call signUp', () async {
      final container = createContainer();
      when(
        () => mockAuthService.register(
          password: any(named: 'password'),
          username: any(named: 'username'),
          publicKeyBase64: any(named: 'publicKeyBase64'),
        ),
      ).thenAnswer((_) async => Success(null));
      final notifier = container.read(registerFormStateProvider.notifier);

      notifier.onPasswordChanged('123');
      notifier.onUsernameChanged('ab');
      notifier.onConfirmPasswordChanged('1234');

      notifier.submit();

      verifyNever(
        () => mockAuthService.register(
          password: any(named: 'password'),
          username: any(named: 'username'),
          publicKeyBase64: any(named: 'publicKeyBase64'),
        ),
      );
    });
  });

  group('Valid inputs tests', () {
    test('assert state with valid input', () {
      fakeAsync((async) {
        final container = createContainer();
        container.listen(registerFormStateProvider, (_, _) {});
        when(
          () => mockAuthService.register(
            username: any(named: 'username'),
            password: any(named: 'password'),
            publicKeyBase64: any(named: 'publicKeyBase64'),
          ),
        ).thenAnswer((_) async => Success(null));
        final notifier = container.read(registerFormStateProvider.notifier);

        notifier.onPasswordChanged('validPassword123');
        notifier.onUsernameChanged('validUsername');
        notifier.onConfirmPasswordChanged('validPassword123');
        async.elapse(const Duration(milliseconds: 500));
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));

        final state = container.read(registerFormStateProvider);
        final expectedState = const RegisterFormState(
          username: 'validUsername',
          usernameState: UsernameState.available,
          password: 'validPassword123',
          confirmPassword: 'validPassword123',
        );
        expect(state, expectedState);
      });
    });
    test('test loading state during submit', () async {
      fakeAsync((async) async {
        final container = createContainer();
        container.listen(registerFormStateProvider, (_, _) {});
        when(
          () => mockAuthService.register(
            username: any(named: 'username'),
            password: any(named: 'password'),
            publicKeyBase64: any(named: 'publicKeyBase64'),
          ),
        ).thenAnswer((_) async {
          Future.delayed(const Duration(seconds: 1));
          return Success(null);
        });
        final notifier = container.read(registerFormStateProvider.notifier);

        notifier.onPasswordChanged('validPassword123');
        notifier.onUsernameChanged('validUsername');
        notifier.onConfirmPasswordChanged('validPassword123');
        mockUsernameStateNotifier.emit(const AsyncValue.data(true));
        await notifier.submit();
        final state = container.read(registerFormStateProvider);
        expect(state.isLoading, true);
        async.elapse(const Duration(seconds: 1));
        final stateAfter = container.read(registerFormStateProvider);
        expect(stateAfter.isLoading, false);
      });
    });
    test('submit with valid input should call signUp', () async {
      final container = createContainer();
      when(
        () => mockAuthService.register(
          password: any(named: 'password'),
          username: any(named: 'username'),
          publicKeyBase64: any(named: 'publicKeyBase64'),
        ),
      ).thenAnswer((_) async => Success(null));
      final notifier = container.read(registerFormStateProvider.notifier);

      notifier.onPasswordChanged('password123');
      notifier.onUsernameChanged('testuser');
      notifier.onConfirmPasswordChanged('password123');
      mockUsernameStateNotifier.emit(const AsyncValue.data(true));
      await notifier.submit();
      verify(
        () => mockAuthService.register(
          username: 'testuser',
          password: 'password123',
          publicKeyBase64: publicKeyBase64,
        ),
      );
    });
    test('failure during submit should set generalError', () async {
      final container = createContainer();
      when(
        () => mockAuthService.register(
          username: any(named: 'username'),
          password: any(named: 'password'),
          publicKeyBase64: any(named: 'publicKeyBase64'),
        ),
      ).thenAnswer((_) async => Failure('Sign up failed'));
      final notifier = container.read(registerFormStateProvider.notifier);

      notifier.onPasswordChanged('password123');
      notifier.onUsernameChanged('testuser');
      notifier.onConfirmPasswordChanged('password123');
      mockUsernameStateNotifier.emit(const AsyncValue.data(true));

      await notifier.submit();
      var state = container.read(registerFormStateProvider);
      expect(state.generalError, 'Sign up failed');
    });
  });

  test('response to username state', () async {
    final container = createContainer();
    when(
      () => mockAuthService.register(
        password: any(named: 'password'),
        username: any(named: 'username'),
        publicKeyBase64: any(named: 'publicKeyBase64'),
      ),
    ).thenAnswer((_) async => Success(null));
    final notifier = container.read(registerFormStateProvider.notifier);
    notifier.onPasswordChanged('password123');
    notifier.onUsernameChanged('testuser');
    notifier.onConfirmPasswordChanged('password123');

    // Simulate username state as unavailable
    mockUsernameStateNotifier.emit(const AsyncValue.data(false));
    await notifier.submit();
    var state = container.read(registerFormStateProvider);
    expect(state.usernameState, UsernameState.unavailable);
    expect(state.usernameError, ValidatorMessages.usernameUnavailable);
    // Simulate username state as loading
    mockUsernameStateNotifier.emit(const AsyncLoading());
    await notifier.submit();
    state = container.read(registerFormStateProvider);
    expect(state.usernameState, UsernameState.checking);
    expect(state.usernameError, null);
    // Simulate username state as error
    mockUsernameStateNotifier.emit(
      const AsyncError('Username is not available', StackTrace.empty),
    );
    await notifier.submit();
    state = container.read(registerFormStateProvider);
    expect(state.usernameState, UsernameState.error);
    expect(state.usernameError, ValidatorMessages.unexpectedError);
    verifyNever(
      () => mockAuthService.register(
        username: any(named: 'username'),
        password: any(named: 'password'),
        publicKeyBase64: any(named: 'publicKeyBase64'),
      ),
    );
    // Simulate username state as available
    mockUsernameStateNotifier.emit(const AsyncValue.data(true));
    await notifier.submit();
    state = container.read(registerFormStateProvider);
    expect(state.usernameState, UsernameState.available);
    expect(state.usernameError, null);
    verify(
      () => mockAuthService.register(
        password: 'password123',
        username: 'testuser',
        publicKeyBase64: publicKeyBase64,
      ),
    );
  });
}
