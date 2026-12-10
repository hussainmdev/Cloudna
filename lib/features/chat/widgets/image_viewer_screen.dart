import 'package:cloudna/features/chat/providers/file_bytes_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageViewerScreen extends ConsumerWidget {
  const ImageViewerScreen({super.key, required this.imageId});

  final String imageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageBytes = ref.watch(fileBytesProvider(imageId));
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Hero(
        tag: imageId,
        child: Center(
          child: imageBytes.maybeWhen(
            orElse: () => const CircularProgressIndicator(),
            data: (bytes) {
              if (bytes == null) {
                return const Text('Image not found');
              }
              return SizedBox.expand(
                child: InteractiveViewer(
                  child: Image.memory(bytes),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
