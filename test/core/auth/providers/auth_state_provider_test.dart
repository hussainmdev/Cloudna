import 'dart:async';

import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/shared/models/app_user.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MockAuthService extends Mock implements AuthService {}

void main() {
  late MockAuthService mockAuthService;
  setUp(() {
    mockAuthService = MockAuthService();
  });
  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [
        supabaseAuthServiceProvider.overrideWithValue(mockAuthService),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test(
    'emits sequence of user state updates as auth session changes',
    () async {
      final user = AppUser(
        id: '1',
        email: 'user1@example.com',
        name: 'User 1',
        bio: 'Bio 1',
        avatarUrl: 'https://example.com/avatar1.jpg',
      );
      final error = Exception('Auth error');

      final states = <AsyncValue<AppUser?>>[];
      final controller = StreamController<Result<AppUser?, Object>>();
      addTearDown(() => controller.close());
      when(
        () => mockAuthService.authStateChange,
      ).thenAnswer((_) => controller.stream);
      final container = createContainer();
      final subscription = container.listen(
        authStateProvider,
        (_, newValue) {
          states.add(newValue);
        },
        onError: (error, _) {
          states.add(AsyncError<AppUser?>(error, StackTrace.current));
        },
      );
      addTearDown(subscription.close);

      controller.add(Success(null));
      await pumpEventQueue();
      controller.add(Success(user));
      await pumpEventQueue();
      controller.add(Failure(error));
      await pumpEventQueue();

      // asserts;
      expect(states.length, 3, reason: 'Expected 3 state updates');

      // state 1: user data
      expect(states[1].value?.id, user.id);
      expect(states[1].value?.email, user.email);
      // state 2: null user
      expect(states[0].value, isNull);
      // state 3: error
      expect(states[2].hasError, isTrue);
      expect(states[2].error.toString(), contains(error.toString()));
    },
  );
}
