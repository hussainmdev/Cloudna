// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spaceService)
final spaceServiceProvider = SpaceServiceProvider._();

final class SpaceServiceProvider
    extends $FunctionalProvider<ISpaceService, ISpaceService, ISpaceService>
    with $Provider<ISpaceService> {
  SpaceServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spaceServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spaceServiceHash();

  @$internal
  @override
  $ProviderElement<ISpaceService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ISpaceService create(Ref ref) {
    return spaceService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ISpaceService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ISpaceService>(value),
    );
  }
}

String _$spaceServiceHash() => r'2888ff2994c64b4c51f08340422965b60d4cba9e';
