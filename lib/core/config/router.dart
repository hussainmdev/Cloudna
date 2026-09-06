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
      final backupConfirmation = ref.read(backupConfirmationProvider);
      final spaceState = ref.read(spaceStateProvider);

      final currentLocation = state.matchedLocation;

      // Route definitions
      final splashLoc = const SplashRoute().location;
      final loginLoc = const LoginRoute().location;
      final registerLoc = const RegisterRoute().location;
      final recoveryPhraseLoc = const RecoveryPhraseRoute().location;
      final pairingLoc = const PairingRoute().location;
      final chatLoc = const ChatRoute().location;

      // Route groupings
      final isSplash = currentLocation == splashLoc;
      final isAuthRoute =
          currentLocation == loginLoc ||
          currentLocation == registerLoc ||
          currentLocation.startsWith('/recovery-phrase');

      // 1. Initial boot / Core initialization
      if (authState.status == AuthStatus.initial) {
        return isSplash ? null : splashLoc;
      }

      // 2. Unauthenticated Gate
      if (authState.status == AuthStatus.unauthenticated) {
        if (isAuthRoute) return null;
        return loginLoc;
      }

      // 3. Authenticated Flow
      // A. Guard against async loading for critical security/auth checks
      if (backupConfirmation.isLoading || spaceState.isLoading) {
        return isSplash ? null : splashLoc;
      }

      // B. Enforce recovery phrase backup before accessing app
      final isRecoveryPhraseStored = backupConfirmation.value ?? false;
      if (!isRecoveryPhraseStored) {
        return currentLocation == recoveryPhraseLoc ? null : recoveryPhraseLoc;
      }

      // C. Space Pairing Gate
      final hasSpaceKey = spaceState.value != null;
      if (!hasSpaceKey) {
        return currentLocation == pairingLoc ? null : pairingLoc;
      }

      // D. Fully Authenticated & Paired - prevent access to onboarding/auth/pairing
      final isPairing = currentLocation == pairingLoc;
      if (isAuthRoute || isPairing || isSplash) {
        return chatLoc;
      }

      // Allow standard in-app navigation
      return null;
    },
  );
}
