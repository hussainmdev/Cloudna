// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_phrase_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(verifyPhraseUseCase)
final verifyPhraseUseCaseProvider = VerifyPhraseUseCaseProvider._();

final class VerifyPhraseUseCaseProvider
    extends
        $FunctionalProvider<
          VerifyPhraseUseCase,
          VerifyPhraseUseCase,
          VerifyPhraseUseCase
        >
    with $Provider<VerifyPhraseUseCase> {
  VerifyPhraseUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyPhraseUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyPhraseUseCaseHash();

  @$internal
  @override
  $ProviderElement<VerifyPhraseUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VerifyPhraseUseCase create(Ref ref) {
    return verifyPhraseUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VerifyPhraseUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VerifyPhraseUseCase>(value),
    );
  }
}

String _$verifyPhraseUseCaseHash() =>
    r'e6f8e2e27655e0c1df6febceab84db8572933ad5';
