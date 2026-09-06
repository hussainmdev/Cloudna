// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'composer_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ComposerStateNotifier)
final composerStateProvider = ComposerStateNotifierProvider._();

final class ComposerStateNotifierProvider
    extends $NotifierProvider<ComposerStateNotifier, ComposerState> {
  ComposerStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'composerStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$composerStateNotifierHash();

  @$internal
  @override
  ComposerStateNotifier create() => ComposerStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ComposerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ComposerState>(value),
    );
  }
}

String _$composerStateNotifierHash() =>
    r'611cd43ff4e9ea9095311fde9dbd90f81656b486';

abstract class _$ComposerStateNotifier extends $Notifier<ComposerState> {
  ComposerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ComposerState, ComposerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ComposerState, ComposerState>,
              ComposerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
