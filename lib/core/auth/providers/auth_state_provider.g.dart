// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authStateChange)
final authStateChangeProvider = AuthStateChangeProvider._();

final class AuthStateChangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<Result<AppUser?, Object>>,
          Result<AppUser?, Object>,
          Stream<Result<AppUser?, Object>>
        >
    with
        $FutureModifier<Result<AppUser?, Object>>,
        $StreamProvider<Result<AppUser?, Object>> {
  AuthStateChangeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateChangeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateChangeHash();

  @$internal
  @override
  $StreamProviderElement<Result<AppUser?, Object>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Result<AppUser?, Object>> create(Ref ref) {
    return authStateChange(ref);
  }
}

String _$authStateChangeHash() => r'909ef29191a0f60d0117e8e8368436354c5750de';

@ProviderFor(authState)
final authStateProvider = AuthStateProvider._();

final class AuthStateProvider
    extends $FunctionalProvider<AppAuthState, AppAuthState, AppAuthState>
    with $Provider<AppAuthState> {
  AuthStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateHash();

  @$internal
  @override
  $ProviderElement<AppAuthState> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppAuthState create(Ref ref) {
    return authState(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppAuthState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppAuthState>(value),
    );
  }
}

String _$authStateHash() => r'714d8382ed0a5ad3b87ac15ab1e530f2d4e716a0';
