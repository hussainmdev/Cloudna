// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_form_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SignUpFormStateNotifier)
final signUpFormStateProvider = SignUpFormStateNotifierProvider._();

final class SignUpFormStateNotifierProvider
    extends $NotifierProvider<SignUpFormStateNotifier, SignUpFormState> {
  SignUpFormStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signUpFormStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signUpFormStateNotifierHash();

  @$internal
  @override
  SignUpFormStateNotifier create() => SignUpFormStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignUpFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignUpFormState>(value),
    );
  }
}

String _$signUpFormStateNotifierHash() =>
    r'0f940c54f2df04fd64de9da66e6232761bc32be5';

abstract class _$SignUpFormStateNotifier extends $Notifier<SignUpFormState> {
  SignUpFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SignUpFormState, SignUpFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignUpFormState, SignUpFormState>,
              SignUpFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
