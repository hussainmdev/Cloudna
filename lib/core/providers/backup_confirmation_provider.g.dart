// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_confirmation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BackupConfirmation)
final backupConfirmationProvider = BackupConfirmationProvider._();

final class BackupConfirmationProvider
    extends $AsyncNotifierProvider<BackupConfirmation, bool> {
  BackupConfirmationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backupConfirmationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backupConfirmationHash();

  @$internal
  @override
  BackupConfirmation create() => BackupConfirmation();
}

String _$backupConfirmationHash() =>
    r'80c3710bb78303dec08d3766b7acd92c577861f1';

abstract class _$BackupConfirmation extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
