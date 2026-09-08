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
  static const double _maxWidth = 500;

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
        image = Image.memory(bytes, cacheWidth: _cacheWidth);
      });
    }
    final aspectRatio = attachment.width! / attachment.height!;
    return SizedBox(
      width: _maxWidth,
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          layoutBuilder: (newWidget, previousChildren) {
            return Stack(
              fit: StackFit.expand,
              children: [...previousChildren, ?newWidget],
            );
          },
          child: GestureDetector(
            onTap: () {
              ImageViewerRoute(imageId: attachment.id).push(context);
            },
            child:
                Hero(
                  tag: attachment.id,
                  child: image ??
                  SizedBox.expand(
                    child: BlurHash(
                      hash: attachment.blurHash ?? '',
                      imageFit: BoxFit.cover,
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
