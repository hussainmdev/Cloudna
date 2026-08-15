import 'package:bip39_mnemonic/bip39_mnemonic.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ErrorMapper {
  static String map(Object error) {
    if (error is AuthException) {
      return switch (error.code) {
        'invalid_credentials' => 'Invalid email or password. Please try again.',
        'user_not_found' => 'No user found with the provided email.',
        'email_exists' => 'A user with this email already exists. Please use a different email.',
        'same_password' => 'The new password cannot be the same as the old password.',
        _ => 'An unexpected error occurred. Please try again.',
      };
    } else if (error is PostgrestException) {
      return 'An unexpected error occurred. Please try again.';
    } else if (error is MnemonicException) {
      return 'Invalid format. Please check your recovery words and try again.';
    }
    else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}