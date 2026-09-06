import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:image/image.dart' as img;
import 'package:blurhash_dart/blurhash_dart.dart';

part 'compression_service.g.dart';

@riverpod
ICompressionService compressionService(Ref ref) {
  return CompressionService();
}

abstract class ICompressionService {
  Future<Uint8List> compressImage(Uint8List imageBytes);

  String? generateImageBlurHash(Uint8List imageBytes);
}

class CompressionService implements ICompressionService {
  const CompressionService();

  @override
  Future<Uint8List> compressImage(Uint8List imageBytes) async {
    return await compute(_compressImage, imageBytes);
  }

  static Future<Uint8List> _compressImage(Uint8List imageBytes) async {
    return await FlutterImageCompress.compressWithList(
      imageBytes,
      minHeight: 1280,
      minWidth: 1280,
      quality: 75,
      format: .webp,
    );
  }

  @override
  String? generateImageBlurHash(Uint8List compressedImageBytes) {
    final image = img.decodeImage(compressedImageBytes);
    if (image == null) return null;
    final tinyImage = img.copyResize(image, width: 32, height: 32);
    final blurHash = BlurHash.encode(tinyImage);
    return blurHash.hash;
  }
}
