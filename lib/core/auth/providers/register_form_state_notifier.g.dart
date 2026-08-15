// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_form_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisterFormStateNotifier)
final registerFormStateProvider = RegisterFormStateNotifierProvider._();

final class RegisterFormStateNotifierProvider
    extends $NotifierProvider<RegisterFormStateNotifier, RegisterFormState> {
  RegisterFormStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerFormStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerFormStateNotifierHash();

  @$internal
  @override
  RegisterFormStateNotifier create() => RegisterFormStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisterFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisterFormState>(value),
    );
  }
}

String _$registerFormStateNotifierHash() =>
    r'63335b7404cc7601032ce927b67fcd3f62e7ff43';

abstract class _$RegisterFormStateNotifier
    extends $Notifier<RegisterFormState> {
  RegisterFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RegisterFormState, RegisterFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegisterFormState, RegisterFormState>,
              RegisterFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
