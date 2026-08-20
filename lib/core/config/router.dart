import 'package:cloudna/core/auth/enums/auth_status.dart';
import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/config/auth_change_notifier.dart';
import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/providers/is_recovery_phrase_stored_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final refreshListenable = AuthChangeNotifier(ref);
  return GoRouter(
    debugLogDiagnostics: true,
    routes: $appRoutes,
    refreshListenable: refreshListenable,
    initialLocation: const HomeRoute().location,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final status = authState.status;
      final isLoggingIn = state.matchedLocation == const LoginRoute().location;
      final isRegistering =
          state.matchedLocation == const RegisterRoute().location || state.matchedLocation.startsWith('/recovery-phrase');
      final isRecoveringKey =
          state.matchedLocation == const RecoverKeyRoute().location;

      final isRecoveryPhraseStored = ref.read(isRecoveryPhraseStoredProvider);

      switch (status) {
        case AuthStatus.unauthenticated:
          if (isLoggingIn || isRegistering) {
            return null;
          }
          return const LoginRoute().location;
        case AuthStatus.authenticated:
          if (isLoggingIn || isRecoveringKey) {
            return const HomeRoute().location;
          }
          if (!isRegistering && !isRecoveryPhraseStored) {
            return const ConfirmPhraseBackupRoute().location;
          }
        case AuthStatus.authenticatedWithoutKey:
          return const RecoverKeyRoute().location;
        case AuthStatus.initial:
          // TODO: Handle initial state
          return null;

      }
    },
  );
}
