import 'dart:io';

import 'package:cloudna/core/config/routes.dart';
import 'package:cloudna/core/models/app_file.dart';
import 'package:cloudna/features/chat/providers/file_bytes_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Attachment extends ConsumerWidget {
  const Attachment({super.key, required this.attachment});

  final AppFile attachment;
  static const int _cacheWidth = 400;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget? image;
    final hasLocalPath = attachment.localPath != null;
    final attachmentBytes = ref.watch(
      fileBytesProvider(hasLocalPath ? null : attachment.id),
    );

    if (hasLocalPath) {
      image = kIsWeb
          ? Image.network(attachment.localPath!, cacheWidth: _cacheWidth)
          : Image.file(File(attachment.localPath!), cacheWidth: _cacheWidth);
    } else {
      attachmentBytes.whenData((bytes) {
        if (bytes == null) return;
        image = Image.memory(bytes);
      });
    }
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        children: [
          if (attachment.blurHash != null)
            AspectRatio(
              aspectRatio: attachment.width! / attachment.height!,
              child: BlurHash(
                hash: attachment.blurHash!,
                imageFit: BoxFit.cover,
                curve: Curves.easeInOut,
                duration: const Duration(milliseconds: 500),
                decodingWidth: attachment.width!,
                decodingHeight: attachment.height!,
              ),
            ),
          if (image != null)
            GestureDetector(
              behavior: .translucent,
              onTap: () {
                ImageViewerRoute(imageId: attachment.id).push(context);
              },
              child: Hero(tag: attachment.id, child: image!),
            ),
        ],
      ),
    );
  }
}
