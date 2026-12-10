import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class PickedImagePreview extends StatelessWidget {
  const PickedImagePreview({
    super.key,
    required this.imagePath,
    required this.removeImage,
  });

  final String imagePath;
  final void Function() removeImage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: kIsWeb
              ? Image.network(
            imagePath,
            width: 30,
            height: 30,
            fit: BoxFit.cover,
          )
              : Image.file(
            File(imagePath),
            width: 30,
            height: 30,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: GestureDetector(
            onTap: removeImage,
            child: const Icon(Icons.cancel, size: 16, color: Colors.red),
          ),
        ),
      ],
    );
  }
}
