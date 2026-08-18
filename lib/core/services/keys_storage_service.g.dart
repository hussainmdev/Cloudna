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
          KeysStorageService,
          KeysStorageService,
          KeysStorageService
        >
    with $Provider<KeysStorageService> {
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
  $ProviderElement<KeysStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KeysStorageService create(Ref ref) {
    return keysStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeysStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeysStorageService>(value),
    );
  }
}

String _$keysStorageServiceHash() =>
    r'e48b0c5b5bc1d3d362d68690de01bc679651285a';
