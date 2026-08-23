import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/auth/states/app_auth_state.dart';
import 'package:cloudna/core/services/user_identity_service.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:cloudna/core/auth/enums/auth_status.dart';

import 'package:cloudna/core/providers/crypto_state_provider.dart';

class MockAuthService extends Mock implements AuthService {}

class MockIdentityKeyService extends Mock implements IdentityKeyService {}

void main() {
  late X25519 x25519;
  late AuthTestHarness harness;
  tearDown(() {
    harness.dispose();
  });
  setUp(() {
    x25519 = X25519();
  });

  test('emits unauthenticated when no session exists', () async {
    harness = AuthTestHarness();

    await harness.emitAuth(Success(null));

    expect(harness.currentState.status, AuthStatus.unauthenticated);
  });

  test(
    'emits authenticatedWithoutKey when user logged in but key is missing',
    () async {
      harness = AuthTestHarness(initialKeyPair: null);

      await harness.emitAuth(
        Success(
          const AppUser(
            id: '123',
            email: '',
            name: '',
            username: '',
            bio: '',
            avatarUrl: '',
          ),
        ),
      );

      expect(harness.currentState.status, AuthStatus.authenticatedWithoutKey);
    },
  );

  test('emits authenticated when user logged in and key is loaded', () async {
    final keyPair = await x25519.newKeyPair();
    harness = AuthTestHarness(initialKeyPair: keyPair);

    await harness.emitAuth(
      Success(
        const AppUser(
          id: '123',
          email: '',
          name: '',
          username: '',
          bio: '',
          avatarUrl: '',
        ),
      ),
    );

    expect(harness.currentState.status, AuthStatus.authenticated);
  });
  group('transitions', () {
    test('unauthenticated -> authenticatedWithoutKey', () async {
      harness = AuthTestHarness(initialKeyPair: null);

      await harness.emitAuth(Success(null));
      expect(harness.currentState.status, AuthStatus.unauthenticated);

      await harness.emitAuth(
        Success(
          const AppUser(
            id: '123',
            email: '',
            name: '',
            username: '',
            bio: '',
            avatarUrl: '',
          ),
        ),
      );
      expect(harness.currentState.status, AuthStatus.authenticatedWithoutKey);
    });
    test('authenticatedWithoutKey -> authenticated', () async {
      final keyPair = await x25519.newKeyPair();
      harness = AuthTestHarness(initialKeyPair: null);
      await harness.emitAuth(
        Success(
          const AppUser(
            id: '123',
            email: '',
            name: '',
            username: '',
            bio: '',
            avatarUrl: '',
          ),
        ),
      );
      expect(harness.currentState.status, AuthStatus.authenticatedWithoutKey);
      await pumpEventQueue();

      harness.setKeyPair(keyPair);
      await pumpEventQueue();
      expect(harness.currentState.status, AuthStatus.authenticated);
    });
    test('authenticated -> unauthenticated', () async {
      final keyPair = await x25519.newKeyPair();
      harness = AuthTestHarness(initialKeyPair: keyPair);

      await harness.emitAuth(
        Success(
          const AppUser(
            id: '123',
            email: '',
            name: '',
            username: '',
            bio: '',
            avatarUrl: '',
          ),
        ),
      );
      expect(harness.currentState.status, AuthStatus.authenticated);

      await harness.emitAuth(Success(null));
      expect(harness.currentState.status, AuthStatus.unauthenticated);
    });
  });
}

class AuthTestHarness {
  final mockAuth = MockAuthService();
  final mockKey = MockIdentityKeyService();
  final authStream = StreamController<Result<AppUser?, Object>>.broadcast();

  late final ProviderContainer container;
  final states = <AppAuthState>[];

  AuthTestHarness({SimpleKeyPair? initialKeyPair}) {
    when(() => mockAuth.authStateChange).thenAnswer((_) => authStream.stream);
    when(
      () => mockKey.getStoredKeyPair(),
    ).thenAnswer((_) async => initialKeyPair);
    container = ProviderContainer(
      overrides: [
        supabaseAuthServiceProvider.overrideWithValue(mockAuth),
        identityKeyServiceProvider.overrideWithValue(mockKey),
      ],
    );

    // Automatically record all emissions
    container.listen<AppAuthState>(authStateProvider, (_, next) {
      states.add(next);
    }, fireImmediately: true);
  }

  void setKeyPair(SimpleKeyPair keyPair) {
    container.read(cryptoStateProvider.notifier).setKeyPair(keyPair);
  }

  /// Helper to emit an auth event and wait for all async loops to settle
  Future<void> emitAuth(Result<AppUser?, Object> result) async {
    await pumpEventQueue();
    authStream.add(result);
    await pumpEventQueue();
  }

  AppAuthState get currentState => states.last;

  void dispose() {
    authStream.close();
    container.dispose();
  }
}
