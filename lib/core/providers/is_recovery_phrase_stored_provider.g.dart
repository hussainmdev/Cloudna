// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'is_recovery_phrase_stored_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IsRecoveryPhraseStored)
final isRecoveryPhraseStoredProvider = IsRecoveryPhraseStoredProvider._();

final class IsRecoveryPhraseStoredProvider
    extends $NotifierProvider<IsRecoveryPhraseStored, bool> {
  IsRecoveryPhraseStoredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isRecoveryPhraseStoredProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isRecoveryPhraseStoredHash();

  @$internal
  @override
  IsRecoveryPhraseStored create() => IsRecoveryPhraseStored();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isRecoveryPhraseStoredHash() =>
    r'8c2b512238743dbfb1827ef35e95f382b94f0407';

abstract class _$IsRecoveryPhraseStored extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
