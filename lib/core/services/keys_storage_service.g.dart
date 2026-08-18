// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keys_storage_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(keysStorageService)
final keysStorageServiceProvider = KeysStorageServiceProvider._();

final class KeysStorageServiceProvider
    extends
        $FunctionalProvider<
          IKeysStorageService,
          IKeysStorageService,
          IKeysStorageService
        >
    with $Provider<IKeysStorageService> {
  KeysStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keysStorageServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keysStorageServiceHash();

  @$internal
  @override
  $ProviderElement<IKeysStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IKeysStorageService create(Ref ref) {
    return keysStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IKeysStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IKeysStorageService>(value),
    );
  }
}

String _$keysStorageServiceHash() =>
    r'4ddf47e9cf68af8601ad8ce8b982874bd0fa60eb';
