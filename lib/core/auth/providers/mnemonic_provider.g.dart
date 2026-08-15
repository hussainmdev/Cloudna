// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mnemonic_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mnemonicProvider)
final mnemonicProviderProvider = MnemonicProviderProvider._();

final class MnemonicProviderProvider
    extends $FunctionalProvider<Mnemonic, Mnemonic, Mnemonic>
    with $Provider<Mnemonic> {
  MnemonicProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mnemonicProviderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mnemonicProviderHash();

  @$internal
  @override
  $ProviderElement<Mnemonic> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Mnemonic create(Ref ref) {
    return mnemonicProvider(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Mnemonic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Mnemonic>(value),
    );
  }
}

String _$mnemonicProviderHash() => r'4bf16b1310ff19c29048e897cceccca381a9a81f';
