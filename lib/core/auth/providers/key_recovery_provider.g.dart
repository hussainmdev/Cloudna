// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'key_recovery_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(KeyRecovery)
final keyRecoveryProvider = KeyRecoveryProvider._();

final class KeyRecoveryProvider
    extends $AsyncNotifierProvider<KeyRecovery, void> {
  KeyRecoveryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keyRecoveryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keyRecoveryHash();

  @$internal
  @override
  KeyRecovery create() => KeyRecovery();
}

String _$keyRecoveryHash() => r'd260d8aad5afa6dceb23970cb102a7b6b578d2d9';

abstract class _$KeyRecovery extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
