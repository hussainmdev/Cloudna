// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $homeRoute,
  $loginRoute,
  $registerRoute,
  $recoverKeyRoute,
  $recoveryPhraseRoute,
  $restoreIdentityRoute,
  $splashRoute,
  $pairingRoute,
  $chatRoute,
  $imageViewerRoute,
];

RouteBase get $homeRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $HomeRoute._fromState,
);

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => const LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $registerRoute => GoRouteData.$route(
  path: '/register',
  hasOverriddenOnExit: false,
  factory: $RegisterRoute._fromState,
);

mixin $RegisterRoute on GoRouteData {
  static RegisterRoute _fromState(GoRouterState state) => const RegisterRoute();

  @override
  String get location => GoRouteData.$location('/register');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recoverKeyRoute => GoRouteData.$route(
  path: '/recover-key',
  hasOverriddenOnExit: false,
  factory: $RecoverKeyRoute._fromState,
);

mixin $RecoverKeyRoute on GoRouteData {
  static RecoverKeyRoute _fromState(GoRouterState state) =>
      const RecoverKeyRoute();

  @override
  String get location => GoRouteData.$location('/recover-key');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recoveryPhraseRoute => GoRouteData.$route(
  path: '/recovery-phrase',
  hasOverriddenOnExit: false,
  factory: $RecoveryPhraseRoute._fromState,
);

mixin $RecoveryPhraseRoute on GoRouteData {
  static RecoveryPhraseRoute _fromState(GoRouterState state) =>
      const RecoveryPhraseRoute();

  @override
  String get location => GoRouteData.$location('/recovery-phrase');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $restoreIdentityRoute => GoRouteData.$route(
  path: '/restore-identity',
  hasOverriddenOnExit: false,
  factory: $RestoreIdentityRoute._fromState,
);

mixin $RestoreIdentityRoute on GoRouteData {
  static RestoreIdentityRoute _fromState(GoRouterState state) =>
      const RestoreIdentityRoute();

  @override
  String get location => GoRouteData.$location('/restore-identity');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/splash',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/splash');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $pairingRoute => GoRouteData.$route(
  path: '/pairing',
  hasOverriddenOnExit: false,
  factory: $PairingRoute._fromState,
);

mixin $PairingRoute on GoRouteData {
  static PairingRoute _fromState(GoRouterState state) => const PairingRoute();

  @override
  String get location => GoRouteData.$location('/pairing');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $chatRoute => GoRouteData.$route(
  path: '/chat',
  hasOverriddenOnExit: false,
  factory: $ChatRoute._fromState,
);

mixin $ChatRoute on GoRouteData {
  static ChatRoute _fromState(GoRouterState state) => const ChatRoute();

  @override
  String get location => GoRouteData.$location('/chat');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $imageViewerRoute => GoRouteData.$route(
  path: '/image-viewer',
  hasOverriddenOnExit: false,
  factory: $ImageViewerRoute._fromState,
);

mixin $ImageViewerRoute on GoRouteData {
  static ImageViewerRoute _fromState(GoRouterState state) =>
      ImageViewerRoute(imageId: state.uri.queryParameters['image-id']!);

  ImageViewerRoute get _self => this as ImageViewerRoute;

  @override
  String get location => GoRouteData.$location(
    '/image-viewer',
    queryParams: {'image-id': _self.imageId},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
