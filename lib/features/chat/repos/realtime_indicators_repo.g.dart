// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'realtime_indicators_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(realtimeIndicatorsRepo)
final realtimeIndicatorsRepoProvider = RealtimeIndicatorsRepoProvider._();

final class RealtimeIndicatorsRepoProvider
    extends
        $FunctionalProvider<
          IRealtimeIndicatorsRepo,
          IRealtimeIndicatorsRepo,
          IRealtimeIndicatorsRepo
        >
    with $Provider<IRealtimeIndicatorsRepo> {
  RealtimeIndicatorsRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'realtimeIndicatorsRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$realtimeIndicatorsRepoHash();

  @$internal
  @override
  $ProviderElement<IRealtimeIndicatorsRepo> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IRealtimeIndicatorsRepo create(Ref ref) {
    return realtimeIndicatorsRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IRealtimeIndicatorsRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IRealtimeIndicatorsRepo>(value),
    );
  }
}

String _$realtimeIndicatorsRepoHash() =>
    r'8de926ae6292ce329e1d571ae3a620cc49e27779';
