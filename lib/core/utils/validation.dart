import 'package:flutter/widgets.dart';

import '../localization/generated/app_localizations.dart';

/// Centralized form field validators shared across features.
class Validation {
  static String? validateName(String? value, {AppLocalizations? l10n}) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.authFullNameRequired ?? 'Please enter your name';
    }
    return null;
  }

  static bool _isEmailValid(String email) {
    return RegExp(r'^[\w-\.]+@[a-zA-Z]+\.[a-zA-Z]{2,}$').hasMatch(email);
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    } else if (!_isEmailValid(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value, {AppLocalizations? l10n}) {
    if (value == null || value.isEmpty) {
      return l10n?.authPasswordRequired ?? 'Please enter a password';
    } else if (value.length < 6) {
      return l10n?.authPasswordTooShort ??
          'Password must be at least 6 characters long';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? value, {
    TextEditingController? passwordController,
  }) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    } else if (value != passwordController?.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? validatePhone(String? value, {AppLocalizations? l10n}) {
    final cleaned = (value ?? '').replaceAll(RegExp(r'\s+'), '');
    if (cleaned.isEmpty) {
      return l10n?.authPhoneRequired ?? 'Please enter your phone number';
    } else if (!_isValidPhoneNumber(cleaned)) {
      return l10n?.authPhoneInvalid ?? 'Please enter a valid phone number';
    }
    return null;
  }

  static bool _isValidPhoneNumber(String phoneNumber) {
    const pattern = r'^[+]?[0-9]{10,13}$';
    return RegExp(pattern).hasMatch(phoneNumber);
  }

  static String? validateDropdown(String? value) {
    if (value == null) {
      return 'Please select an option';
    }
    return null;
  }

  static String? otpValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Required';
    }
    if (!RegExp(r'^\d$').hasMatch(value)) {
      return 'Must be a digit';
    }
    return null;
  }
}
