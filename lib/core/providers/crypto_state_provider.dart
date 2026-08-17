import 'dart:convert';

import 'package:cloudna/core/services/identity_key_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/states/crypto_state.dart';
import 'package:cryptography/cryptography.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'crypto_state_provider.g.dart';

@Riverpod(keepAlive: true)
class CryptoStateNotifier extends _$CryptoStateNotifier {
  late IdentityKeyService _identityKeyService;

  @override
  Future<CryptoState> build() async {
    _identityKeyService = ref.read(identityKeyServiceProvider);
    final storedKeyPair = await _identityKeyService.getStoredKeyPair();
    return CryptoState(keyPair: storedKeyPair);
  }

  Future<void> recoverKeyPairFromMnemonic(String mnemonicSentence) async {
    final mnemonicResult = _identityKeyService.generateMnemonicFromSentence(
      mnemonicSentence,
    );
    if (mnemonicResult is Failure) {
      state = AsyncError((mnemonicResult as Failure).error, StackTrace.current);
      return;
    }
    final mnemonic = (mnemonicResult as Success).data;
    state = await AsyncValue.guard(() async {
      final recoveredKeyPair = await _identityKeyService
          .generateAndStoreKeyPairFromMnemonic(mnemonic);
      return CryptoState(keyPair: recoveredKeyPair);
    });
  }

  Future<void> generateAndStoreKeyPair() async {
    final mnemonic = _identityKeyService.generateMnemonic();
    print(mnemonic);
    state = await AsyncValue.guard(() async {
      final newKeyPair = await _identityKeyService
          .generateAndStoreKeyPairFromMnemonic(mnemonic);
      return CryptoState(keyPair: newKeyPair, mnemonic: mnemonic);
    });
  }

  Future<String?> get getPublicKeyBase64 async {
    print(state.value);
    if (state.value?.hasKeyPair == false) await generateAndStoreKeyPair();
    final publicKey = await state.value?.keyPair?.extractPublicKey();
    print(publicKey);
    if (publicKey == null) {
      return null;
    }
    return base64Encode(publicKey.bytes);
  }

  // used in auth state provider test
  void setKeyPair(SimpleKeyPair keyPair) {
    state = AsyncData(CryptoState(keyPair: keyPair));
  }

  void clearMnemonic() {
    final currentState = state.value;
    if (currentState == null) return;
    state = AsyncData(CryptoState(keyPair: currentState.keyPair));
  }

  void clear() {
    state = const AsyncData(CryptoState());
  }
}
