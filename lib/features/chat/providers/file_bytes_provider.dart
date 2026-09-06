import 'dart:typed_data';

import 'package:cloudna/features/chat/repos/attachment_cache_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'file_bytes_provider.g.dart';

@riverpod
Future<Uint8List?> fileBytes(Ref ref, String? id) async {
  if (id == null) {
    return null;
  }
  final attachmentCacheRepo = ref.watch(attachmentCacheRepoProvider);
  final cachedBytes = attachmentCacheRepo.get(id);
  if (cachedBytes != null) return cachedBytes;
  await attachmentCacheRepo.fetchAndCache(id);
  return attachmentCacheRepo.get(id);
}
