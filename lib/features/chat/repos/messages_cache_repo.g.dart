// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_cache_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(messagesCacheRepo)
final messagesCacheRepoProvider = MessagesCacheRepoProvider._();

final class MessagesCacheRepoProvider
    extends
        $FunctionalProvider<
          IMessagesCacheRepo,
          IMessagesCacheRepo,
          IMessagesCacheRepo
        >
    with $Provider<IMessagesCacheRepo> {
  MessagesCacheRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messagesCacheRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messagesCacheRepoHash();

  @$internal
  @override
  $ProviderElement<IMessagesCacheRepo> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IMessagesCacheRepo create(Ref ref) {
    return messagesCacheRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IMessagesCacheRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IMessagesCacheRepo>(value),
    );
  }
}

String _$messagesCacheRepoHash() => r'8932391b8bf9765d1ead6e4010839d83cf367c0f';
