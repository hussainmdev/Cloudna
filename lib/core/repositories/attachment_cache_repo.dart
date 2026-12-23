import 'dart:async';
import 'dart:typed_data';

import 'package:cloudna/core/repositories/cloud_storage_repo.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attachment_cache_repo.g.dart';

@Riverpod(keepAlive: true)
IAttachmentCacheRepo attachmentCacheRepo(Ref ref) {
  final cloudStorageRepo = ref.watch(cloudStorageRepoProvider);
  final cacheRepo = AttachmentCacheRepo(cloudStorageRepo);
  ref.onDispose(() {
    cacheRepo.dispose();
  });
  return cacheRepo;
}

abstract class IAttachmentCacheRepo {
  Future<void> fetchAndCache(String id);

  void put(String id, Uint8List data);


  Uint8List? get(String id);

  void dispose();
}

class AttachmentCacheRepo implements IAttachmentCacheRepo {
  final ICloudStorageRepo _cloudStorageRepo;

  AttachmentCacheRepo(this._cloudStorageRepo);

  final _cache = <String, Uint8List>{};
  static const int _maxCacheSize = 10 * 1024 * 1024; // 10 MB
  final Set<String> _loading = {};

  int _calculateCacheSize(Map<String, Uint8List> cache) {
    return cache.values.fold(0, (cacheSize, e) => cacheSize + e.length);
  }

  int get _currentCacheSize {
    return _calculateCacheSize(_cache);
  }

  void _clearSpace(int spaceSize) {
    final newMap = Map<String, Uint8List>.from(_cache);
    while (_calculateCacheSize(newMap) + spaceSize > _maxCacheSize) {
      newMap.remove(newMap.keys.first);
    }
    _cache.clear();
    _cache.addAll(newMap);
  }

  @override
  Future<void> fetchAndCache(String id) async {
    if (_cache.containsKey(id) || _loading.contains(id)) return;
    _loading.add(id);
    final result = await _cloudStorageRepo.downloadFile(id);
    switch (result) {
      case Success(:final data):
        put(id, data);
        break;
      case Failure():
        break;
    }
    _loading.remove(id);
  }

  @override
  void put(String id, Uint8List data) {
    final fileSize = data.length;
    if (_currentCacheSize + fileSize > _maxCacheSize) {
      _clearSpace(fileSize);
    }
    _cache[id] = data;
  }

  @override
  Uint8List? get(String id) {
    return _cache[id];
  }

  @override
  void dispose() {
    _cache.clear();
    _loading.clear();
  }
}
