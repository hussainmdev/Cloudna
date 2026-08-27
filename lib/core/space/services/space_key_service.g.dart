// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_key_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spaceKeyService)
final spaceKeyServiceProvider = SpaceKeyServiceProvider._();

final class SpaceKeyServiceProvider
    extends
        $FunctionalProvider<
          ISpaceKeyService,
          ISpaceKeyService,
          ISpaceKeyService
        >
    with $Provider<ISpaceKeyService> {
  SpaceKeyServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spaceKeyServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spaceKeyServiceHash();

  @$internal
  @override
  $ProviderElement<ISpaceKeyService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ISpaceKeyService create(Ref ref) {
    return spaceKeyService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ISpaceKeyService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ISpaceKeyService>(value),
    );
  }
}

String _$spaceKeyServiceHash() => r'a8906a5357e0b0fae766fb732534bbb8dc550e25';
