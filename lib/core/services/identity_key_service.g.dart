// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_key_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(identityKeyService)
final identityKeyServiceProvider = IdentityKeyServiceProvider._();

final class IdentityKeyServiceProvider
    extends
        $FunctionalProvider<
          IIdentityKeyService,
          IIdentityKeyService,
          IIdentityKeyService
        >
    with $Provider<IIdentityKeyService> {
  IdentityKeyServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'identityKeyServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$identityKeyServiceHash();

  @$internal
  @override
  $ProviderElement<IIdentityKeyService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IIdentityKeyService create(Ref ref) {
    return identityKeyService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IIdentityKeyService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IIdentityKeyService>(value),
    );
  }
}

String _$identityKeyServiceHash() =>
    r'2a80bb93522ac4bd6cac6be1dede8e8e44bdedcc';
