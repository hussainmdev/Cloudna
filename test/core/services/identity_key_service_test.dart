import 'dart:convert';

import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:cloudna/core/shared/utils/result.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:cloudna/core/services/user_identity_service.dart';

class MockSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late MockSecureStorage mockSecureStorage;
  late IdentityKeyService identityKeyService;

  setUp(() {
    mockSecureStorage = MockSecureStorage();
    identityKeyService = IdentityKeyService(mockSecureStorage);
  });

  group('mnemonicFromSentence()', () {
    test(
      'should return success with mnemonic from valid sentence no matter how many space between the words',
      () {
        const validMnemonic =
            'abandon  abandon   abandon   abandon      abandon abandon abandon abandon abandon abandon abandon about';
        final mnemonic = identityKeyService.generateMnemonicFromSentence(
          validMnemonic,
        );
        expect(mnemonic, isA<Success<Mnemonic, Object>>());
      },
    );
    test('should return failure with error if sentence not valid', () {
      // invalid number of words (should be 12)
      var invalidMnemonic = 'abandon abandon';
      final result = identityKeyService.generateMnemonicFromSentence(
        invalidMnemonic,
      );
      expect(result, isA<Failure<Mnemonic, Object>>());

      // invalid words (not in BIP39 wordlist)
      invalidMnemonic = 'fsafa dfasfa dsfaf';
      final result2 = identityKeyService.generateMnemonicFromSentence(
        invalidMnemonic,
      );
      expect(result2, isA<Failure<Mnemonic, Object>>());
    });
  });

  group('key pair generation, storage, and exporting', () {
    test(
      'should generate and call secure storage service to store seed',
      () async {
        when(
          () => mockSecureStorage.write(
            key: 'cloudna_identity_key_pair_seed',
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async {});
        final mnemonic = identityKeyService.generateMnemonic();
        final result = await identityKeyService
            .generateAndStoreKeyPairFromMnemonic(mnemonic);
        expect(result, isA<SimpleKeyPair>());
        verify(
          () => mockSecureStorage.write(
            key: 'cloudna_identity_key_pair_seed',
            value: any(named: 'value'),
          ),
        );
      },
    );
    test('should export public key from stored seed', () async {
      final mnemonic = identityKeyService.generateMnemonic();
      final testSeed = base64Encode(mnemonic.seed.sublist(0, 32));
      when(
        () => mockSecureStorage.read(key: 'cloudna_identity_key_pair_seed'),
      ).thenAnswer((_) async => testSeed);
      final result = await identityKeyService.exportPublicKeyBase64;
      expect(result, isA<String>());
      expect(result, isNotEmpty);
    });
  });
}
