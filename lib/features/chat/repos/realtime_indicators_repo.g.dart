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
    r'c6d3ceaa083aeba70822c51cb6a20124fd39cde7';
