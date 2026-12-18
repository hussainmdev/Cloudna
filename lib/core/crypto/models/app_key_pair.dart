import 'dart:convert';
import 'dart:typed_data';

class AppKeyPair {
  final Uint8List publicKey;
  final Uint8List privateKey;

  String get publicKeyBase64 => base64UrlEncode(publicKey);

  String get privateKeyBase64 => base64UrlEncode(privateKey);

  const AppKeyPair({required this.publicKey, required this.privateKey});

  factory AppKeyPair.fromBase64({
    required String publicKeyBase64,
    required String privateKeyBase64,
  }) {
    return AppKeyPair(
      publicKey: base64Decode(publicKeyBase64),
      privateKey: base64Decode(privateKeyBase64),
    );
  }
}
