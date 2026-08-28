import 'package:cloudna/core/auth/enums/auth_status.dart';
import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/config/router_listenable.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/providers/backup_confirmation_provider.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final refreshListenable = RouterListenable(ref);
  return GoRouter(
    debugLogDiagnostics: true,
    routes: $appRoutes,
    refreshListenable: refreshListenable,
    initialLocation: const ChatRoute().location,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final status = authState.status;
      final isLoggingIn = state.matchedLocation == const LoginRoute().location;
      final isRegistering =
          state.matchedLocation == const RegisterRoute().location ||
          state.matchedLocation.startsWith('/recovery-phrase');
      final isPairing = state.matchedLocation == const PairingRoute().location;
      final isRecoveryPhraseStored =
          ref.read(backupConfirmationProvider).value ?? false;

      final hasSpaceKey = ref.read(spaceStateProvider).value != null;
      final isLoadingSpace = ref.read(spaceStateProvider).isLoading;
      print('has space key: $hasSpaceKey');
      print('is loading space: $isLoadingSpace');
      switch (status) {
        case AuthStatus.unauthenticated:
          if (isLoggingIn || isRegistering) {
            return null;
          }
          return const LoginRoute().location;
        case AuthStatus.authenticated:
          if (!isRecoveryPhraseStored) {
            return const RecoveryPhraseRoute().location;
          }
          if (isLoadingSpace){
            print('showing loading spacce key');
            return const SplashRoute().location;
          }
          if (!hasSpaceKey) {
            return const PairingRoute().location;
          }
          return const ChatRoute().location;
        case AuthStatus.initial:
          return const SplashRoute().location;
      }
    },
  );
}
