import 'dart:typed_data';

class AppKeyPair {
  final Uint8List publicKey;
  final Uint8List privateKey;

  const AppKeyPair({required this.publicKey, required this.privateKey});
}
