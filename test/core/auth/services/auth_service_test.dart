import 'dart:async';

import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class MockGoTrueClient extends Mock implements GoTrueClient {}

void main() {
  late SupabaseAuthService supabaseAuthService;
  late MockGoTrueClient mockGoTrueClient;
  late StreamController<AuthState> authStateController;
  final testEmail = 'test@example.com';
  final testPassword = 'password123';
  setUp(() {
    mockGoTrueClient = MockGoTrueClient();
    supabaseAuthService = SupabaseAuthService(mockGoTrueClient);
    authStateController = StreamController<AuthState>();
  });
  
  tearDown(() {
    authStateController.close();
  });

  group('SignInWithEmail()', () {
    test('should return Success when sign in is successful', () async {
      when(
        () => mockGoTrueClient.signInWithPassword(
          password: testPassword,
          email: testEmail,
        ),
      ).thenAnswer((_) async => AuthResponse());
      final result = await supabaseAuthService.signInWithEmail(
        testEmail,
        testPassword,
      );
      print(result);
      expect(result, isA<Success>());
    });
    test('should return Failure when sign in fails', () async {
      when(
        () => mockGoTrueClient.signInWithPassword(
          password: testPassword,
          email: testEmail,
        ),
      ).thenThrow(AuthException('Invalid credentials'));
      final result = await supabaseAuthService.signInWithEmail(
        testEmail,
        testPassword,
      );
      expect(result, isA<Failure>());
    });
  });

  group('SignUpWithEmail()', () {
    test('should return Success when sign up is successful', () async {
      when(
        () => mockGoTrueClient.signUp(password: testPassword, email: testEmail),
      ).thenAnswer((_) async => AuthResponse());
      final result = await supabaseAuthService.signUpWithEmail(
        testEmail,
        testPassword,
      );
      expect(result, isA<Success>());
    });
    test('should return Failure when sign up fails', () async {
      when(
        () => mockGoTrueClient.signUp(password: testPassword, email: testEmail),
      ).thenThrow(AuthException('Email already in use'));
      final result = await supabaseAuthService.signUpWithEmail(
        testEmail,
        testPassword,
      );
      expect(result, isA<Failure>());
    });
  });

  group('signOut()', () {
    test('should return Success when sign out is successful', () async {
      when(() => mockGoTrueClient.signOut()).thenAnswer((_) async => null);
      final result = await supabaseAuthService.signOut();
      expect(result, isA<Success>());
    });
    test('should return Failure when sign out fails', () async {
      when(
        () => mockGoTrueClient.signOut(),
      ).thenThrow(AuthException('Sign out failed'));
      final result = await supabaseAuthService.signOut();
      expect(result, isA<Failure>());
    });
  });

  group('authStateChanges', () {
    test('should emit updates when auth state changes', () async {
      final testUser = User(
        id: '1',
        email: testEmail,
        appMetadata: {},
        userMetadata: {},
        aud: '',
        createdAt: '',
      );
      final testInitialAuthState = AuthState(
        AuthChangeEvent.initialSession,
        null,
      );
      final testAuthenticatedAuthState = AuthState(
        AuthChangeEvent.signedIn,
        Session(accessToken: '', tokenType: '', user: testUser),
      );
      final testSignedOutAuthState = AuthState(AuthChangeEvent.signedOut, null);

      when(
        () => mockGoTrueClient.onAuthStateChange,
      ).thenAnswer((_) => authStateController.stream);
      expectLater(
        supabaseAuthService.authStateChange,
        emitsInOrder([
          isA<Success<void, Object>>(),
          isA<Success<AppUser, Object>>(),
          isA<Success<void, Object>>(),
          isA<Failure<void, Object>>(),
        ]),
      );
      authStateController.add(testInitialAuthState);
      authStateController.add(testAuthenticatedAuthState);
      authStateController.add(testSignedOutAuthState);
      authStateController.addError(AuthException('Auth state change error'));
    });
  });
}
