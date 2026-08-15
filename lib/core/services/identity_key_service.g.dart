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
          IdentityKeyService,
          IdentityKeyService,
          IdentityKeyService
        >
    with $Provider<IdentityKeyService> {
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
  $ProviderElement<IdentityKeyService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IdentityKeyService create(Ref ref) {
    return identityKeyService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IdentityKeyService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IdentityKeyService>(value),
    );
  }
}

String _$identityKeyServiceHash() =>
    r'b63824fb2ee2762d4465b8a97ca7117770478cd8';
