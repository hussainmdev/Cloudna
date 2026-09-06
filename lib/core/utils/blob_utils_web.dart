
import 'dart:typed_data';
import 'dart:js_interop';

import 'package:web/web.dart' as web;


abstract class BlobUtils{
  static void revokeBlobUrl(String? url) {
    if (url == null) return;
    web.URL.revokeObjectURL(url);
  }
  static String? createBlobUrl(Uint8List bytes) {
    final blob = web.Blob([bytes.toJS].toJS);
    return web.URL.createObjectURL(blob);
  }
}

