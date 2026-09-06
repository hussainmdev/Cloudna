// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compression_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(compressionService)
final compressionServiceProvider = CompressionServiceProvider._();

final class CompressionServiceProvider
    extends
        $FunctionalProvider<
          ICompressionService,
          ICompressionService,
          ICompressionService
        >
    with $Provider<ICompressionService> {
  CompressionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'compressionServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$compressionServiceHash();

  @$internal
  @override
  $ProviderElement<ICompressionService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ICompressionService create(Ref ref) {
    return compressionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICompressionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICompressionService>(value),
    );
  }
}

String _$compressionServiceHash() =>
    r'508503418d9b28d73f377aa55f9889b06679ff61';
