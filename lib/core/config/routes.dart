import 'package:cloudna/core/auth/screens/restore_identity_screen.dart';
import 'package:cloudna/core/auth/screens/login_screen.dart';
import 'package:cloudna/core/auth/screens/recovery_phrase_screen.dart';
import 'package:cloudna/core/auth/screens/register_screen.dart';
import 'package:cloudna/core/space/screens/pairing_screen.dart';
import 'package:cloudna/features/chat/screens/chat_screen.dart';
import 'package:cloudna/features/chat/widgets/image_viewer_screen.dart';
import 'package:cloudna/features/home/screens/home_screen.dart';
import 'package:cloudna/features/splash/splash_screen.dart';
import 'package:material_ui/material_ui.dart';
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

@TypedGoRoute<RecoveryPhraseRoute>(path: '/recovery-phrase')
class RecoveryPhraseRoute extends GoRouteData with $RecoveryPhraseRoute {
  const RecoveryPhraseRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      RecoveryPhraseScreen();
}

@TypedGoRoute<RestoreIdentityRoute>(path: '/restore-identity')
class RestoreIdentityRoute extends GoRouteData with $RestoreIdentityRoute {
  const RestoreIdentityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const RestoreIdentityScreen();
  }
}

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashScreen();
  }
}

@TypedGoRoute<PairingRoute>(path: '/pairing')
class PairingRoute extends GoRouteData with $PairingRoute {
  const PairingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PairingScreen();
  }
}

@TypedGoRoute<ChatRoute>(path: '/chat')
class ChatRoute extends GoRouteData with $ChatRoute {
  const ChatRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ChatScreen();
  }
}

@TypedGoRoute<ImageViewerRoute>(path: '/image-viewer')
class ImageViewerRoute extends GoRouteData with $ImageViewerRoute {
  const ImageViewerRoute({required this.imageId});

  final String imageId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ImageViewerScreen(imageId: imageId);
  }
}
