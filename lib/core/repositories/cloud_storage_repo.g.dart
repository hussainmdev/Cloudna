// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cloud_storage_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cloudStorageRepo)
final cloudStorageRepoProvider = CloudStorageRepoProvider._();

final class CloudStorageRepoProvider
    extends
        $FunctionalProvider<
          ICloudStorageRepo,
          ICloudStorageRepo,
          ICloudStorageRepo
        >
    with $Provider<ICloudStorageRepo> {
  CloudStorageRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cloudStorageRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cloudStorageRepoHash();

  @$internal
  @override
  $ProviderElement<ICloudStorageRepo> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ICloudStorageRepo create(Ref ref) {
    return cloudStorageRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICloudStorageRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICloudStorageRepo>(value),
    );
  }
}

String _$cloudStorageRepoHash() => r'a995a6ee6412f2a0059ac1ec8b045e70adcf82bc';
