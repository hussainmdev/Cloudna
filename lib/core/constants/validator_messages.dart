abstract class ValidatorMessages {
  static const String invalidEmail = 'Invalid email address';
  static const String emailRequired = 'Email is required';
  static const String invalidUsername = 'Username must be at least 3 characters long and can only contain letters, numbers, and underscores';
  static const String usernameRequired = 'Username is required';
  static const String usernameUnavailable = 'Username is not available';
  static const String invalidPassword = 'Password must be at least 8 characters long';
  static const String passwordRequired = 'Password is required';
  static const String passwordMismatch = 'Passwords do not match';
  static const String confirmPasswordRequired = 'Confirm password is required';
  static const String unexpectedError = 'An unexpected error occurred. Please try again later.';
  static const String recoveryPhraseRequired = 'Recovery phrase is required';
  static const String invalidRecoveryPhrase = 'Recovery phrase is invalid. It must contain exactly 12 words.';

}
