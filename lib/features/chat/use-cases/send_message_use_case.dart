import 'dart:typed_data';

import 'package:cloudna/core/models/app_file.dart';
import 'package:cloudna/core/models/app_file_type.dart';
import 'package:cloudna/core/repositories/cloud_storage_repo.dart';
import 'package:cloudna/core/services/compression_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/utils/blob_utils.dart';
import 'package:cloudna/features/chat/enums/message_status.dart';
import 'package:cloudna/features/chat/models/message.dart';
import 'package:cloudna/features/chat/repos/attachment_cache_repo.dart';
import 'package:cloudna/features/chat/repos/chat_repo.dart';
import 'package:cloudna/features/chat/repos/messages_cache_repo.dart';
import 'package:cross_file/cross_file.dart';
import 'package:uuid/uuid.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'send_message_use_case.g.dart';

@riverpod
SendMessageUseCase sendMessageUseCase(Ref ref) {
  final chatRepo = ref.watch(chatRepoProvider);
  final cloudStorageRepo = ref.watch(cloudStorageRepoProvider);
  final compressionService = ref.watch(compressionServiceProvider);
  final attachmentCacheRepo = ref.watch(attachmentCacheRepoProvider);
  final cacheRepo = ref.watch(messagesCacheRepoProvider);
  return SendMessageUseCase(
    chatRepo!,
    cloudStorageRepo,
    compressionService,
    attachmentCacheRepo,
    cacheRepo
  );
}

class SendMessageUseCase {
  static const _uuid = Uuid();
  final IChatRepo _chatRepo;
  final ICloudStorageRepo _cloudStorageRepo;
  final ICompressionService _compressionService;
  final IAttachmentCacheRepo _attachmentCacheRepo;
  final IMessagesCacheRepo _cacheRepo;

  const SendMessageUseCase(
    this._chatRepo,
    this._cloudStorageRepo,
    this._compressionService,
    this._attachmentCacheRepo,
    this._cacheRepo,
  );

  (int width, int height)? _getWebPDimensions(Uint8List bytes) {
    if (bytes.length < 30) return null;

    final view = ByteData.sublistView(bytes);

    // Bytes 12..15 hold the chunk format: 'VP8 ' (0x20) or 'VP8X' (0x58)
    final formatTag = bytes[15];

    // 1. Pure Lossy ('VP8 ')
    if (formatTag == 0x20) {
      final width = view.getUint16(26, Endian.little) & 0x3FFF;
      final height = view.getUint16(28, Endian.little) & 0x3FFF;
      return (width, height);
    }

    // 2. Extended WebP ('VP8X') — used for lossy images with alpha or metadata
    if (formatTag == 0x58) {
      final width = 1 + (bytes[24] | (bytes[25] << 8) | (bytes[26] << 16));
      final height = 1 + (bytes[27] | (bytes[28] << 8) | (bytes[29] << 16));
      return (width, height);
    }

    // 3. Lossless WebP ('VP8L')
    if (formatTag == 0x4C) {
      final b1 = bytes[21], b2 = bytes[22], b3 = bytes[23], b4 = bytes[24];
      final width = 1 + (((b2 & 0x3F) << 8) | b1);
      final height = 1 + (((b4 & 0x0F) << 10) | (b3 << 2) | ((b2 & 0xC0) >> 6));
      return (width, height);
    }

    return null;
  }

  void call({String? text, XFile? attachment, String? repliedToId}) async {
    AppFile? file;
    if (attachment != null) {
      file = AppFile.fromFileAsync(attachment);
    }
    final id = _uuid.v4();
    Message? repliedTo;
    if (repliedToId != null) {
      repliedTo = _cacheRepo.getMessage(repliedToId);
    }
    var message = Message(
      id: id,
      text: text,
      timestamp: DateTime.now().toUtc(),
      isMine: true,
      attachment: file,
      repliedTo: repliedTo,
    );
    _cacheRepo.upsertMessage(message);
    if (file != null) {
      final fileBytes = await attachment!.readAsBytes();
      if (file.type != AppFileType.image) return;
      final compressedBytes = await _compressionService.compressImage(
        fileBytes,
      );
      final dimensions = _getWebPDimensions(compressedBytes);
      final (width, height) = dimensions!;
      _attachmentCacheRepo.put(id, compressedBytes);
      final blurHash = _compressionService.generateImageBlurHash(
        compressedBytes,
      );

      file = file.copyWith(
        size: compressedBytes.length,
        blurHash: blurHash,
        width: width,
        height: height,
      );
      message = message.copyWith(attachment: file);
      final uploadResult = await _cloudStorageRepo.uploadFile(
        file,
        compressedBytes,
      );
      if (uploadResult is Failure) {
        _cacheRepo.upsertMessage(message.copyWith(status: MessageStatus.failed));
        return;
      }

      // revoke the blob of the uncompressed image
      BlobUtils.revokeBlobUrl(file.localPath);
      file = file.copyWith(localPath: null);
      message = message.copyWith(attachment: file);
      _cacheRepo.upsertMessage(message);
    }
    final result = await _chatRepo.sendMessage(message);
    switch (result) {
      case Success():
        _cacheRepo.upsertMessage(message.copyWith(status: MessageStatus.sent));
      case Failure():
        _cacheRepo.upsertMessage(message.copyWith(status: MessageStatus.failed));
    }
    return;
  }
}
