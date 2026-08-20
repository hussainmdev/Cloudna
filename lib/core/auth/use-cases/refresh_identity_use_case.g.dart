// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_identity_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(refreshIdentityUseCase)
final refreshIdentityUseCaseProvider = RefreshIdentityUseCaseProvider._();

final class RefreshIdentityUseCaseProvider
    extends
        $FunctionalProvider<
          RefreshIdentityUseCase,
          RefreshIdentityUseCase,
          RefreshIdentityUseCase
        >
    with $Provider<RefreshIdentityUseCase> {
  RefreshIdentityUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshIdentityUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshIdentityUseCaseHash();

  @$internal
  @override
  $ProviderElement<RefreshIdentityUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RefreshIdentityUseCase create(Ref ref) {
    return refreshIdentityUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RefreshIdentityUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RefreshIdentityUseCase>(value),
    );
  }
}

String _$refreshIdentityUseCaseHash() =>
    r'2f031a9b140fd8e70d17ff7f61cc8e04f69b9213';
