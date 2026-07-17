import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';
import 'package:password_strength/password_strength.dart' as password_strength;
import 'package:validate_phone_number/validation.dart';

extension EmailValidator on String {
  bool get isValidEmail {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+\-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(this);
  }

  String? get validateEmail {
    if (isEmpty) return 'Please enter an email';
    if (!isValidEmail) return 'Please enter a valid email';
    return null;
  }
}

extension PhoneNumberValidator on String {
  /// Validates a Nepal phone number (NP-specific format + length).
  bool get isValidPhoneNumber {
    return Validator.validatePhoneNumber(this, 'NP') &&
        RegExp(r'^(98|97)\d{8}$').hasMatch(this);
  }

  /// Validates a phone number for the given ISO country code (e.g. 'US', 'IN').
  bool isValidPhoneNumberFor(String countryCode) {
    return Validator.validatePhoneNumber(this, countryCode);
  }

  String? get validatePhoneNumber {
    if (isEmpty) return 'Please enter a phone number';
    if (!isValidPhoneNumber) return 'Please enter a valid phone number';
    return null;
  }

  String? validatePhoneNumberFor(String countryCode) {
    if (isEmpty) return 'Please enter a phone number';
    if (!isValidPhoneNumberFor(countryCode)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }
}

extension PasswordValidator on String {
  bool get isLessThanMaxLength => length <= 20;

  bool get hasMinLength => length >= 8;

  bool get hasValidLength => isLessThanMaxLength && hasMinLength;

  bool get hasUpperCase => RegExp(r'[A-Z]').hasMatch(this);

  bool get hasLowerCase => RegExp(r'[a-z]').hasMatch(this);

  bool get hasLetters => hasUpperCase || hasLowerCase;

  bool get hasDigits => RegExp(r'[0-9]').hasMatch(this);

  bool get hasSpecialCharacters =>
      RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(this);

  String? get validatePassword {
    if (isEmpty) return 'Please enter a password';
    if (!hasMinLength) return 'Password must be at least 8 characters';
    if (!isLessThanMaxLength) return 'Password cannot exceed 20 characters';
    if (!hasLetters) return 'Password must contain at least one letter';
    // if (!hasLowerCase) return 'Password must contain at least one lowercase letter';
    if (!hasDigits) return 'Password must contain at least one digit';
    if (!hasSpecialCharacters) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  String? validateConfirmPassword(String? password) {
    if (isEmpty) return 'Please enter confirm password';
    if (!hasMinLength) return 'Password must be at least 8 characters';
    if (this != password) return 'Passwords do not match';
    return null;
  }

  PasswordStrengthModel get getPasswordStrength {
    if (isEmpty) {
      return PasswordStrengthModel(
        strength: '',
        value: 0,
        color: Colors.transparent,
      );
    }

    final strength = password_strength.estimatePasswordStrength(this);

    if (strength < 0.3) {
      return PasswordStrengthModel(
        strength: 'Weak',
        value: 0.25,
        color: AppColors.error,
      );
    }
    if (strength < 0.7) {
      return PasswordStrengthModel(
        strength: 'Medium',
        value: 0.5,
        color: AppColors.orange,
      );
    }
    if (strength < 0.9) {
      return PasswordStrengthModel(
        strength: 'Strong',
        value: 0.75,
        color: AppColors.green,
      );
    }

    return PasswordStrengthModel(
      strength: 'Very Strong',
      value: 1.0,
      color: AppColors.green,
    );
  }

  // else {
  //   return PasswordStrengthModel(
  //     strength: '',
  //     value: 0,
  //     color: Colors.transparent,
  //   );
  // }
  // }
}

extension OtpValidator on String {
  String? get validateOtp {
    if (isEmpty) return 'Please enter the code';

    if (!RegExp(r'^\d+$').hasMatch(this)) {
      return 'Please enter valid totp code';
    }
    if (!(length == 6)) return 'Please enter the complete 6-digit code';
    return null;
  }

  bool isValidOtp({int length = 6}) {
    return this.length == length && RegExp(r'^\d+$').hasMatch(this);
  }
}

extension FieldValidator on String {
  String? validateNotEmpty(String fieldName) {
    if (isEmpty) return '$fieldName cannot be empty';
    return null;
  }
}

class PasswordStrengthModel {
  final String strength;
  final double value;
  final Color color;

  PasswordStrengthModel({
    required this.strength,
    required this.value,
    required this.color,
  });
}
