// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_form_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoginFormStateNotifier)
final loginFormStateProvider = LoginFormStateNotifierProvider._();

final class LoginFormStateNotifierProvider
    extends $NotifierProvider<LoginFormStateNotifier, LoginFormState> {
  LoginFormStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginFormStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginFormStateNotifierHash();

  @$internal
  @override
  LoginFormStateNotifier create() => LoginFormStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginFormState>(value),
    );
  }
}

String _$loginFormStateNotifierHash() =>
    r'fd61c721c014c393f5001c831d957a92b2089320';

abstract class _$LoginFormStateNotifier extends $Notifier<LoginFormState> {
  LoginFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginFormState, LoginFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginFormState, LoginFormState>,
              LoginFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
