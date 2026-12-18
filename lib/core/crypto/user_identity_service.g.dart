// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_identity_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userIdentityService)
final userIdentityServiceProvider = UserIdentityServiceProvider._();

final class UserIdentityServiceProvider
    extends
        $FunctionalProvider<
          IUserIdentityService,
          IUserIdentityService,
          IUserIdentityService
        >
    with $Provider<IUserIdentityService> {
  UserIdentityServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userIdentityServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userIdentityServiceHash();

  @$internal
  @override
  $ProviderElement<IUserIdentityService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IUserIdentityService create(Ref ref) {
    return userIdentityService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IUserIdentityService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IUserIdentityService>(value),
    );
  }
}

String _$userIdentityServiceHash() =>
    r'72df2c51a22c085d6e80aba8aa64de77f37bc892';
