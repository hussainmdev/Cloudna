
import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/space/repos/space_key_repo.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'space_state_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<SpaceState?> spaceState(Ref ref) {
  final userId = ref.watch(authStateProvider).user?.id;
  if (userId == null) return Stream.value(null);
  final repo = ref.watch(spaceKeyRepoProvider);
  return repo.watchEncryptedSpaceKey(userId: userId).handleError((error) {
    AppLogger.error('Error watching encrypted space key', error: error);
    return;
  });
}
