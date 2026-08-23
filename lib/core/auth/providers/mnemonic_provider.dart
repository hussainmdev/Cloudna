import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/services/user_identity_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'mnemonic_provider.g.dart';

@Riverpod(keepAlive: true)
Mnemonic mnemonicProvider(Ref ref){
  final service = ref.read(identityKeyServiceProvider);
  return service.generateMnemonic();
}