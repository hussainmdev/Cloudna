import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/use-cases/verify_phrase_use_case.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'backup_confirmation_provider.g.dart';

@riverpod
class BackupConfirmation extends _$BackupConfirmation {
  @override
  FutureOr<bool> build() {
    final identityRepository = ref.watch(identityRepositoryProvider);
    final result = identityRepository.isPhraseStored();
    return switch (result) {
      Success(:final data) => data,
      Failure() => false,
    };
  }

  Future<void> markPhraseAsStored() async {
    final identityRepository = ref.watch(identityRepositoryProvider);
    await identityRepository.markPhraseAsStored();
  }

  Future<bool?> verifyPhrase(String phrase) async {
    state = const AsyncLoading();
    final result = await ref.read(verifyPhraseUseCaseProvider).call(phrase);
    switch (result) {
      case Success(:final data):
        state = AsyncData(data);
        if (data) {
          await markPhraseAsStored();
        }
        return data;
      case Failure(:final error):
        state = AsyncError(error, StackTrace.current);
        return null;
    }
  }
}
