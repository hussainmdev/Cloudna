import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ErrorMapper {
  static String map(Object error) {
    if (error is AuthException) {
      return switch (error.code) {
        'invalid_credentials' => 'No account found for this phrase.',
        _ => 'An unexpected error occurred. Please try again later.',
      };
    } else if (error is MnemonicException) {
      return 'Invalid format. Please check your recovery words and try again.';
    }
    else {
      return 'An unexpected error occurred. Please try again later.';
    }
  }
}
