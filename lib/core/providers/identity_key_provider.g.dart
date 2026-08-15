// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_key_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IdentityKey)
final identityKeyProvider = IdentityKeyProvider._();

final class IdentityKeyProvider
    extends $AsyncNotifierProvider<IdentityKey, SimpleKeyPair?> {
  IdentityKeyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'identityKeyProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$identityKeyHash();

  @$internal
  @override
  IdentityKey create() => IdentityKey();
}

String _$identityKeyHash() => r'b79ead2735ea4a118810596a7865921facda3dc7';

abstract class _$IdentityKey extends $AsyncNotifier<SimpleKeyPair?> {
  FutureOr<SimpleKeyPair?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SimpleKeyPair?>, SimpleKeyPair?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SimpleKeyPair?>, SimpleKeyPair?>,
              AsyncValue<SimpleKeyPair?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
