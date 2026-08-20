import 'package:cloudna/core/auth/use-cases/refresh_identity_use_case.dart';
import 'package:cloudna/core/repositories/identity_repository.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'key_recovery_provider.g.dart';

@riverpod
class KeyRecovery extends _$KeyRecovery {
  @override
  FutureOr<void> build() {}

  Future<bool> verifyPhrase(String phrase) async {
    state = const AsyncLoading();
    final identityRepo = ref.read(identityRepositoryProvider);
    final storedPrivateKey = await identityRepo.checkPhrase(phrase);
    switch (storedPrivateKey) {
      case Success<bool, Object> success:
        state = const AsyncData(null);
        return success.data;
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.current);
        return false;
    }
  }

  Future<String?> refreshIdentity() async {
    state = const AsyncLoading();
    final phrase = await ref.read(refreshIdentityUseCaseProvider).call();
    switch (phrase) {
      case Success<String?, Object> success:
        state = const AsyncData(null);
        return success.data;
      case Failure failure:
        state = AsyncError(failure.error, StackTrace.current);
        return null;
    }
  }
}
