// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cryptoService)
final cryptoServiceProvider = CryptoServiceProvider._();

final class CryptoServiceProvider
    extends $FunctionalProvider<CryptoService, CryptoService, CryptoService>
    with $Provider<CryptoService> {
  CryptoServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cryptoServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cryptoServiceHash();

  @$internal
  @override
  $ProviderElement<CryptoService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CryptoService create(Ref ref) {
    return cryptoService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CryptoService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CryptoService>(value),
    );
  }
}

String _$cryptoServiceHash() => r'6229ff8aa8b32cc81f816803cfd82dcfd7f4461d';
