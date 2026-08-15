import 'package:cloudna/core/services/identity_key_service.dart';
import 'package:cryptography/cryptography.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'identity_key_provider.g.dart';

@Riverpod(keepAlive: true)
class IdentityKey extends _$IdentityKey {
  @override
  Future<SimpleKeyPair?> build() async {
   final service = ref.read(identityKeyServiceProvider);
   return null;
  }
}