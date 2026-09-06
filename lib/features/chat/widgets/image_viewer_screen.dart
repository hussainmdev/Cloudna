import 'package:cloudna/features/chat/providers/file_bytes_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageViewerScreen extends ConsumerWidget {
  const ImageViewerScreen({super.key, required this.imageId});

  final String imageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageBytes = ref.watch(fileBytesProvider(imageId));
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: imageBytes.maybeWhen(
          orElse: () => const CircularProgressIndicator(),
          data: (bytes) {
            if (bytes == null) {
              return const Text('Image not found');
            }
            return InteractiveViewer(
              child: Hero(tag: imageId, child: Image.memory(bytes)),
            );
          },
        ),
      ),
    );
  }
}
