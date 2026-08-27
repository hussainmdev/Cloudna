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
    extends $FunctionalProvider<ICryptoService, ICryptoService, ICryptoService>
    with $Provider<ICryptoService> {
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
  $ProviderElement<ICryptoService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ICryptoService create(Ref ref) {
    return cryptoService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICryptoService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICryptoService>(value),
    );
  }
}

String _$cryptoServiceHash() => r'98822192c8f54fd26713e6846ee09606c967ae56';
