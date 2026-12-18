// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_key_crypto.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spaceKeyCrypto)
final spaceKeyCryptoProvider = SpaceKeyCryptoProvider._();

final class SpaceKeyCryptoProvider
    extends
        $FunctionalProvider<ISpaceKeyCrypto, ISpaceKeyCrypto, ISpaceKeyCrypto>
    with $Provider<ISpaceKeyCrypto> {
  SpaceKeyCryptoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spaceKeyCryptoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spaceKeyCryptoHash();

  @$internal
  @override
  $ProviderElement<ISpaceKeyCrypto> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ISpaceKeyCrypto create(Ref ref) {
    return spaceKeyCrypto(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ISpaceKeyCrypto value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ISpaceKeyCrypto>(value),
    );
  }
}

String _$spaceKeyCryptoHash() => r'42571521787a1b0ddb8b2b1b224f37d782ae7210';
