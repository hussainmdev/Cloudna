import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/services/user_identity_service.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cloudna/core/states/crypto_state.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:cloudna/core/providers/crypto_state_provider.dart';

class MockIdentityKeyService extends Mock implements IdentityKeyService {}


void main() {
  late MockIdentityKeyService mockIdentityKeyService;
  late X25519 x25519;
  setUp(() {
    mockIdentityKeyService = MockIdentityKeyService();
    x25519 = X25519();
  });
  ProviderContainer createContainer() {
    final container = ProviderContainer.test(
      overrides: [
        identityKeyServiceProvider.overrideWithValue(mockIdentityKeyService),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('should return empty crypto state when no key is stored', () async {
    when(
      () => mockIdentityKeyService.getStoredKeyPair(),
    ).thenAnswer((_) async => null);
    final container = createContainer();
    final result = await container.read(cryptoStateProvider.future);
    final expectedState = const CryptoState();
    expect(result, expectedState);
  });

  test(
    'should return crypto state with stored key when key is stored',
    () async {
      final mockKeyPair = await x25519.newKeyPair();
      when(
        () => mockIdentityKeyService.getStoredKeyPair(),
      ).thenAnswer((_) async => mockKeyPair);
      final container = createContainer();
      final result = await container.read(cryptoStateProvider.future);
      final expectedState = CryptoState(keyPair: mockKeyPair);
      expect(result, expectedState);
    },
  );

  test(
    'calling generateKeyAndStoreKey should return crypto state with mnemonic and new key pair',
    () async {
      final container = createContainer();
      final mockKeyPair = await x25519.newKeyPair();
      final mnemonic = Mnemonic.generate(
        Language.english,
        length: MnemonicLength.words12,
      );
      when(
        () => mockIdentityKeyService.generateMnemonic(),
      ).thenAnswer((_) => mnemonic);
      when(
        () => mockIdentityKeyService.generateAndStoreKeyPairFromMnemonic(
          mnemonic,
        ),
      ).thenAnswer((_) async => mockKeyPair);

      await container
          .read(cryptoStateProvider.notifier)
          .generateAndStoreKeyPair();
      final result = container.read(cryptoStateProvider);

      expect(result.value?.keyPair, mockKeyPair);
      expect(result.value?.mnemonic, mnemonic);
    },
  );

  test(
    'calling recover key from mnemonic should return crypto state with new key pair',
    () async {
      final container = createContainer();
      final mockKeyPair = await x25519.newKeyPair();
      final mnemonic = Mnemonic.generate(
        Language.english,
        length: MnemonicLength.words12,
      );
      when(
        () => mockIdentityKeyService.generateMnemonicFromSentence(
          mnemonic.sentence,
        ),
      ).thenAnswer((_) => Success(mnemonic));
      when(
        () => mockIdentityKeyService.generateAndStoreKeyPairFromMnemonic(
          mnemonic,
        ),
      ).thenAnswer((_) async => mockKeyPair);

      await container
          .read(cryptoStateProvider.notifier)
          .recoverKeyPairFromMnemonic(mnemonic.sentence);
      final result = container.read(cryptoStateProvider);

      expect(result.value?.keyPair, mockKeyPair);
      expect(result.value?.mnemonic, null);
    },
  );
}
