import 'package:cloudna/core/auth/services/auth_service.dart';
import 'package:cloudna/core/identity/keys_storage_service.dart';
import 'package:cloudna/core/repositories/attachment_cache_repo.dart';
import 'package:cloudna/core/repositories/messages_cache_repo.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logout_use_case.g.dart';

@riverpod
LogoutUseCase logoutUseCase(Ref ref) {
  return LogoutUseCase(
    ref.read(supabaseAuthServiceProvider),
    ref.read(messagesCacheRepoProvider),
    ref.read(attachmentCacheRepoProvider),
    ref.read(keysStorageServiceProvider),
  );
}

class LogoutUseCase {
  final AuthService _authService;
  final IMessagesCacheRepo _messagesCacheRepo;
  final IAttachmentCacheRepo _attachmentCacheRepo;
  final IKeysStorageService _keysStorageService;

  const LogoutUseCase(
    this._authService,
    this._messagesCacheRepo,
    this._attachmentCacheRepo,
    this._keysStorageService,
  );

  Future<Result<void, Object>> call() async {
    _messagesCacheRepo.clearAll();
    _attachmentCacheRepo.dispose();
    _keysStorageService.clearAll();
    return await _authService.logOut();
  }
}
