import 'package:cloudna/core/auth/enums/auth_status.dart';
import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/config/auth_change_notifier.dart';
import 'package:cloudna/core/config/routes.dart';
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
          state.matchedLocation == const RegisterRoute().location;
      final isRecoveringKey =
          state.matchedLocation == const RecoverKeyRoute().location;

      return switch (status) {
        AuthStatus.authenticated =>
          isLoggingIn || isRegistering || isRecoveringKey
              ? const HomeRoute().location
              : null,
        AuthStatus.unauthenticated =>
          !isLoggingIn && !isRegistering ? const LoginRoute().location : null,
        AuthStatus.authenticatedWithoutKey =>
          !isRecoveringKey ? const RecoverKeyRoute().location : null,
        // TODO: Handle the case when the auth status is initial (e.g., show a splash screen or loading indicator)
        AuthStatus.initial => null,
      };
    },
  );
}
