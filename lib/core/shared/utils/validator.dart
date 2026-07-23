import 'package:cloudna/core/constants/validator_messages.dart';

abstract class Validator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return ValidatorMessages.emailRequired;
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return ValidatorMessages.invalidEmail;
    }
    return null;
  }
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
}