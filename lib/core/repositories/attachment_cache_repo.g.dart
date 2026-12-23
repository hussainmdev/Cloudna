// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_cache_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(attachmentCacheRepo)
final attachmentCacheRepoProvider = AttachmentCacheRepoProvider._();

final class AttachmentCacheRepoProvider
    extends
        $FunctionalProvider<
          IAttachmentCacheRepo,
          IAttachmentCacheRepo,
          IAttachmentCacheRepo
        >
    with $Provider<IAttachmentCacheRepo> {
  AttachmentCacheRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attachmentCacheRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attachmentCacheRepoHash();

  @$internal
  @override
  $ProviderElement<IAttachmentCacheRepo> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IAttachmentCacheRepo create(Ref ref) {
    return attachmentCacheRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IAttachmentCacheRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IAttachmentCacheRepo>(value),
    );
  }
}

String _$attachmentCacheRepoHash() =>
    r'eb9c5c1409b8e934a4c454a61fe0d78bfe39448c';
