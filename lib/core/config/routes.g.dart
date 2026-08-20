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
  $confirmPhraseBackupRoute,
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
  path: '/recovery-phrase/:recoveryPhrase',
  hasOverriddenOnExit: false,
  factory: $RecoveryPhraseRoute._fromState,
);

mixin $RecoveryPhraseRoute on GoRouteData {
  static RecoveryPhraseRoute _fromState(GoRouterState state) =>
      RecoveryPhraseRoute(
        recoveryPhrase: state.pathParameters['recoveryPhrase']!,
      );

  RecoveryPhraseRoute get _self => this as RecoveryPhraseRoute;

  @override
  String get location => GoRouteData.$location(
    '/recovery-phrase/${Uri.encodeComponent(_self.recoveryPhrase)}',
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

RouteBase get $confirmPhraseBackupRoute => GoRouteData.$route(
  path: '/confirm-phrase-backup',
  hasOverriddenOnExit: false,
  factory: $ConfirmPhraseBackupRoute._fromState,
);

mixin $ConfirmPhraseBackupRoute on GoRouteData {
  static ConfirmPhraseBackupRoute _fromState(GoRouterState state) =>
      const ConfirmPhraseBackupRoute();

  @override
  String get location => GoRouteData.$location('/confirm-phrase-backup');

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
