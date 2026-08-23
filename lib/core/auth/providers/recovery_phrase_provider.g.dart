// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_phrase_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecoveryPhrase)
final recoveryPhraseProvider = RecoveryPhraseProvider._();

final class RecoveryPhraseProvider
    extends $NotifierProvider<RecoveryPhrase, List<String>> {
  RecoveryPhraseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recoveryPhraseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recoveryPhraseHash();

  @$internal
  @override
  RecoveryPhrase create() => RecoveryPhrase();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$recoveryPhraseHash() => r'259523775411e13b9e0ee729b6526cfcdb8b6e22';

abstract class _$RecoveryPhrase extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
