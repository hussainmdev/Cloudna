import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_recovery_phrase_stored_provider.g.dart';

@riverpod
class IsRecoveryPhraseStored extends _$IsRecoveryPhraseStored {
  @override
  bool build() {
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
}
