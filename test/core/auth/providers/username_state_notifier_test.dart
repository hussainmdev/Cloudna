import 'dart:async';

import 'package:cloudna/core/auth/providers/username_state_notifier.dart';
import 'package:cloudna/core/services/users_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockUsersService extends Mock implements UsersService {}

void main() {
  late MockUsersService mockUsersService;
  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [
        supabaseUsersServiceProvider.overrideWithValue(mockUsersService),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  setUp(() {
    mockUsersService = MockUsersService();
  });
  group('isUsernameAvailable', () {
    test('returns null in initial state', () {
      final container = createContainer();
      final state = container.read(usernameStateProvider);
      expect(state, const AsyncData<bool?>(null));
    });
    test('returns true when username is available', () async {
      final container = createContainer();
      when(
        () => mockUsersService.isUsernameAvailable('available_username'),
      ).thenAnswer((_) async => Success(true));
      fakeAsync((async) async {
        await container
            .read(usernameStateProvider.notifier)
            .onUsernameChanged('available_username');
        final state = container.read(usernameStateProvider);
        expect(state, const AsyncData<bool?>(true));
      });
    });
    test('returns false when username is unavailable', () async {
      final container = createContainer();
      when(
        () => mockUsersService.isUsernameAvailable('unavailable_username'),
      ).thenAnswer((_) async => Success(false));
      fakeAsync((async) async {
        await container
            .read(usernameStateProvider.notifier)
            .onUsernameChanged('unavailable_username');
        final state = container.read(usernameStateProvider);
        expect(state, const AsyncData<bool?>(false));
      });
    });
    test('returns error when service fails', () async {
      final container = createContainer();
      when(
        () => mockUsersService.isUsernameAvailable('error_username'),
      ).thenAnswer((_) async => Failure(Exception('Service error')));
      fakeAsync((async) async {
        await container
            .read(usernameStateProvider.notifier)
            .onUsernameChanged('error_username');
        final state = container.read(usernameStateProvider);
        expect(state, isA<AsyncError>());
      });
    });
    test('triggers API call right when 500ms elapses', () {
      fakeAsync((async) {
        when(
          () => mockUsersService.isUsernameAvailable('john'),
        ).thenAnswer((_) async => Success(true));
        final container = createContainer();
        container.listen(usernameStateProvider, (_, _) {});
        final notifier = container.read(usernameStateProvider.notifier);
        notifier.onUsernameChanged('john');
        async.elapse(const Duration(milliseconds: 1000));
        async.flushMicrotasks(); // Flush the API Future microtasks
        verify(() => mockUsersService.isUsernameAvailable('john')).called(1);
      });
    });
    test('cancels previous API call if username changes within 500ms', () {
      fakeAsync((async) {
        when(
          () => mockUsersService.isUsernameAvailable('john'),
        ).thenAnswer((_) async => Success(true));
        final container = createContainer();
        container.listen(usernameStateProvider, (_, _) {});
        final notifier = container.read(usernameStateProvider.notifier);
        notifier.onUsernameChanged('j');
        async.elapse(const Duration(milliseconds: 300));
        notifier.onUsernameChanged('jo');
        notifier.onUsernameChanged('john');
        async.elapse(const Duration(milliseconds: 500));
        verify(() => mockUsersService.isUsernameAvailable('john')).called(1);
        verifyNever(() => mockUsersService.isUsernameAvailable('j'));
        verifyNever(() => mockUsersService.isUsernameAvailable('jo'));
      });
    });
    test('test loading state during API call', () {
      fakeAsync((async) {
        when(() => mockUsersService.isUsernameAvailable('john')).thenAnswer((
          _,
        ) {
          return Future.delayed(
            const Duration(milliseconds: 100),
            () => Success(true),
          );
        });
        final container = createContainer();
        container.listen(usernameStateProvider, (_, _) {});
        final notifier = container.read(usernameStateProvider.notifier);
        notifier.onUsernameChanged('john');
        var state = container.read(usernameStateProvider);

        expect(state, isA<AsyncLoading<bool?>>());

        async.elapse(const Duration(milliseconds: 500));
        state = container.read(usernameStateProvider);
        expect(state, isA<AsyncLoading<bool?>>());
        async.elapse(const Duration(milliseconds: 100));
        state = container.read(usernameStateProvider);
        expect(state, const AsyncData<bool?>(true));
      });
    });
  });
}
