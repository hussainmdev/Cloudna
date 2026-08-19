// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'username_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UsernameStateNotifier)
final usernameStateProvider = UsernameStateNotifierProvider._();

final class UsernameStateNotifierProvider
    extends $AsyncNotifierProvider<UsernameStateNotifier, bool?> {
  UsernameStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usernameStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usernameStateNotifierHash();

  @$internal
  @override
  UsernameStateNotifier create() => UsernameStateNotifier();
}

String _$usernameStateNotifierHash() =>
    r'6553d37895fcb4a68542ee495ba59b520490a222';

abstract class _$UsernameStateNotifier extends $AsyncNotifier<bool?> {
  FutureOr<bool?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool?>, bool?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool?>, bool?>,
              AsyncValue<bool?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
