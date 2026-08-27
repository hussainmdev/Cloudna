// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pairing_request_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PairingRequestController)
final pairingRequestControllerProvider = PairingRequestControllerProvider._();

final class PairingRequestControllerProvider
    extends $AsyncNotifierProvider<PairingRequestController, String?> {
  PairingRequestControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pairingRequestControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pairingRequestControllerHash();

  @$internal
  @override
  PairingRequestController create() => PairingRequestController();
}

String _$pairingRequestControllerHash() =>
    r'110bce6332cf1a1f92222248afa701b16f04eebd';

abstract class _$PairingRequestController extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
