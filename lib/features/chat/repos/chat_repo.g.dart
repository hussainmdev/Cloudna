// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatRepo)
final chatRepoProvider = ChatRepoProvider._();

final class ChatRepoProvider
    extends $FunctionalProvider<IChatRepo?, IChatRepo?, IChatRepo?>
    with $Provider<IChatRepo?> {
  ChatRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRepoHash();

  @$internal
  @override
  $ProviderElement<IChatRepo?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IChatRepo? create(Ref ref) {
    return chatRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IChatRepo? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IChatRepo?>(value),
    );
  }
}

String _$chatRepoHash() => r'c7ac7aa15006297b2e109c064ac0238984d24fb9';
