import 'package:cloudna/core/constants/validator_messages.dart';

abstract class Validator {
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return ValidatorMessages.passwordRequired;
    }
    if (value.length < 8) {
      return ValidatorMessages.invalidPassword;
    }
    return null;
  }
  static String? validateConfirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return ValidatorMessages.confirmPasswordRequired;
    }
    if (password != confirmPassword) {
      return ValidatorMessages.passwordMismatch;
    }
    return null;
  }
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return ValidatorMessages.usernameRequired;
    }
    if (value.length < 3) {
      return ValidatorMessages.invalidUsername;
    }
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value)) {
      return ValidatorMessages.invalidUsername;
    }
    return null;
  }
  static String? validateRecoveryPhrase(String? value) {
    if (value == null || value.isEmpty) {
      return ValidatorMessages.recoveryPhraseRequired;
    }
    final words = value.trim().toLowerCase().split(RegExp(r'\s+'));
    if (words.length != 12 || !words.every((word) => RegExp(r'^[a-z]+$').hasMatch(word))) {
      return ValidatorMessages.invalidRecoveryPhrase;
    }
    return null;
  }
}
