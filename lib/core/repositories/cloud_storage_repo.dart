import 'dart:convert';
import 'dart:typed_data';

import 'package:cloudna/core/models/app_file.dart';
import 'package:cloudna/core/providers/supabase_client_provider.dart';
import 'package:cloudna/core/services/crypto_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:cloudna/core/space/states/space_state.dart';
import 'package:cloudna/core/utils/app_logger.dart';
import 'package:cloudna/core/utils/error_mapper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'cloud_storage_repo.g.dart';

@riverpod
ICloudStorageRepo cloudStorageRepo(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  final cryptoService = ref.watch(cryptoServiceProvider);
  final spaceState = ref.watch(spaceStateProvider).requireValue!;
  return CloudStorageRepo(client, cryptoService, spaceState);
}

abstract class ICloudStorageRepo {
  Future<Result<void, Object>> uploadFile(
    AppFile fileInfo,
    Uint8List fileBytes,
  );
  Future<Result<Uint8List, Object>> downloadFile(String id);

}

class CloudStorageRepo implements ICloudStorageRepo {
  final SupabaseClient _client;
  final ICryptoService _cryptoService;
  final SpaceState _spaceState;

  const CloudStorageRepo(this._client, this._cryptoService, this._spaceState);

  Future<void> _insertFileRow({
    required String id,
    required String spaceId,
    required String metadata,
  }) async {
    await _client.from('files').insert({
      'id': id,
      'space_id': spaceId,
      'metadata': metadata,
    });
  }

  Future<String> _getEncryptedMetaData({
    required String id,
    required String name,
    required int size,
    required String cloudPath,
    required String mimeType,
    required String blurHash,
  }) async {
    final metadataJson = utf8.encode(
      jsonEncode({
        'id': id,
        'name': name,
        'path': cloudPath,
        'size': size,
        'mimeType': mimeType,
        'blur_hash': blurHash,
      }),
    );
    final metadata = await _cryptoService.encryptBytes(
      bytes: metadataJson,
      secretKeyBytes: _spaceState.spaceKey,
    );
    return base64UrlEncode(metadata);
  }

  @override
  Future<Result<Uint8List, Object>> downloadFile(String id) async {
    try {
      final encryptedBytes = await _client.storage
          .from('files')
          .download(id);
      final decryptedBytes = await _cryptoService.decryptBytes(
        bytes: encryptedBytes,
        secretKeyBytes: _spaceState.spaceKey,
      );
      return Success(decryptedBytes);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to download file',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void, Object>> uploadFile(
    AppFile fileInfo,
    Uint8List fileBytes,
  ) async {
    try {
      final encryptedBytes = await _cryptoService.encryptBytes(
        bytes: fileBytes,
        secretKeyBytes: _spaceState.spaceKey,
      );
      final metadata = await _getEncryptedMetaData(
        id: fileInfo.id,
        name: fileInfo.name,
        size: fileInfo.size!,
        cloudPath: fileInfo.cloudPath,
        mimeType: fileInfo.mimeType,
        blurHash: fileInfo.blurHash!,
      );
      await _insertFileRow(
        id: fileInfo.id,
        spaceId: _spaceState.spaceId,
        metadata: metadata,
      );
      await _client.storage
          .from('files')
          .uploadBinary(fileInfo.id, encryptedBytes);
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to upload file',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(ErrorMapper.map(e));
    }
  }
}
