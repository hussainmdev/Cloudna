import 'package:cloudna/core/auth/screens/confirm_phrase_backup_screen.dart';
import 'package:cloudna/core/auth/screens/login_screen.dart';
import 'package:cloudna/core/auth/screens/recovery_phrase_screen.dart';
import 'package:cloudna/core/auth/screens/register_screen.dart';
import 'package:cloudna/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

part 'routes.g.dart';

@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeScreen();
  }
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LoginScreen();
  }
}

@TypedGoRoute<RegisterRoute>(path: '/register')
class RegisterRoute extends GoRouteData with $RegisterRoute {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const RegisterScreen();
  }
}

@TypedGoRoute<RecoverKeyRoute>(path: '/recover-key')
class RecoverKeyRoute extends GoRouteData with $RecoverKeyRoute {
  const RecoverKeyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const Scaffold(body: Center(child: Text('Recover Key Screen')));
  }
}

@TypedGoRoute<RecoveryPhraseRoute>(path: '/recovery-phrase/:recoveryPhrase')
class RecoveryPhraseRoute extends GoRouteData with $RecoveryPhraseRoute {
  final String recoveryPhrase;
  const RecoveryPhraseRoute({required this.recoveryPhrase});

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      RecoveryPhraseScreen(recoveryPhrase: recoveryPhrase);
}

@TypedGoRoute<ConfirmPhraseBackupRoute>(path: '/confirm-phrase-backup')
class ConfirmPhraseBackupRoute extends GoRouteData with $ConfirmPhraseBackupRoute {
  const ConfirmPhraseBackupRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ConfirmPhraseBackupScreen();
  }
}
