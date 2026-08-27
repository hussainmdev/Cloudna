// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spaceState)
final spaceStateProvider = SpaceStateProvider._();

final class SpaceStateProvider
    extends
        $FunctionalProvider<
          AsyncValue<SpaceState?>,
          SpaceState?,
          Stream<SpaceState?>
        >
    with $FutureModifier<SpaceState?>, $StreamProvider<SpaceState?> {
  SpaceStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spaceStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spaceStateHash();

  @$internal
  @override
  $StreamProviderElement<SpaceState?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<SpaceState?> create(Ref ref) {
    return spaceState(ref);
  }
}

String _$spaceStateHash() => r'8a027e2c8e16ea23f8c07fe2034d110c2216bb9e';
