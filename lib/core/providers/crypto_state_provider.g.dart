// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CryptoStateNotifier)
final cryptoStateProvider = CryptoStateNotifierProvider._();

final class CryptoStateNotifierProvider
    extends $AsyncNotifierProvider<CryptoStateNotifier, CryptoState> {
  CryptoStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cryptoStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cryptoStateNotifierHash();

  @$internal
  @override
  CryptoStateNotifier create() => CryptoStateNotifier();
}

String _$cryptoStateNotifierHash() =>
    r'f340e0975e170ef5383463553daf325972f06c07';

abstract class _$CryptoStateNotifier extends $AsyncNotifier<CryptoState> {
  FutureOr<CryptoState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CryptoState>, CryptoState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CryptoState>, CryptoState>,
              AsyncValue<CryptoState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
