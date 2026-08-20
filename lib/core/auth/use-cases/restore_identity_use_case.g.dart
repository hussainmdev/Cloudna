// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restore_identity_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(restoreIdentityUseCase)
final restoreIdentityUseCaseProvider = RestoreIdentityUseCaseProvider._();

final class RestoreIdentityUseCaseProvider
    extends
        $FunctionalProvider<
          RestoreIdentityUseCase,
          RestoreIdentityUseCase,
          RestoreIdentityUseCase
        >
    with $Provider<RestoreIdentityUseCase> {
  RestoreIdentityUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restoreIdentityUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restoreIdentityUseCaseHash();

  @$internal
  @override
  $ProviderElement<RestoreIdentityUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RestoreIdentityUseCase create(Ref ref) {
    return restoreIdentityUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestoreIdentityUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestoreIdentityUseCase>(value),
    );
  }
}

String _$restoreIdentityUseCaseHash() =>
    r'cf3771466abe7ba359057eafce513684b14ada4d';
