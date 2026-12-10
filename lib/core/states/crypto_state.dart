import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cryptography/cryptography.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'crypto_state.freezed.dart';

@freezed
abstract class CryptoState with _$CryptoState {
  const CryptoState._();
  const factory CryptoState({
    Mnemonic? mnemonic,
    SimpleKeyPair? keyPair,
  }) = _CryptoState;
  bool get pendingBackup => mnemonic != null;
  bool get hasKeyPair => keyPair != null;
}
