// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_key_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spaceKeyRepo)
final spaceKeyRepoProvider = SpaceKeyRepoProvider._();

final class SpaceKeyRepoProvider
    extends $FunctionalProvider<ISpaceKeyRepo, ISpaceKeyRepo, ISpaceKeyRepo>
    with $Provider<ISpaceKeyRepo> {
  SpaceKeyRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spaceKeyRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spaceKeyRepoHash();

  @$internal
  @override
  $ProviderElement<ISpaceKeyRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ISpaceKeyRepo create(Ref ref) {
    return spaceKeyRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ISpaceKeyRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ISpaceKeyRepo>(value),
    );
  }
}

String _$spaceKeyRepoHash() => r'b1209a21d13ce7f93a40bc5346aec954fb524a9e';
