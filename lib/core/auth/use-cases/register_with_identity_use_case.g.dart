// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_with_identity_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(registerWithIdentityUseCase)
final registerWithIdentityUseCaseProvider =
    RegisterWithIdentityUseCaseProvider._();

final class RegisterWithIdentityUseCaseProvider
    extends
        $FunctionalProvider<
          RegisterWithIdentityUseCase,
          RegisterWithIdentityUseCase,
          RegisterWithIdentityUseCase
        >
    with $Provider<RegisterWithIdentityUseCase> {
  RegisterWithIdentityUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerWithIdentityUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerWithIdentityUseCaseHash();

  @$internal
  @override
  $ProviderElement<RegisterWithIdentityUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RegisterWithIdentityUseCase create(Ref ref) {
    return registerWithIdentityUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisterWithIdentityUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisterWithIdentityUseCase>(value),
    );
  }
}

String _$registerWithIdentityUseCaseHash() =>
    r'00fe9d34b7431c3a1d8c0950aa281298b44e4f9f';
