import 'constants.dart';

/// Form validation utilities
class Validators {
  /// Validate farmer name
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    final trimmed = value.trim();

    if (trimmed.length < AppConstants.minNameLength) {
      return 'Name must be at least ${AppConstants.minNameLength} characters';
    }

    if (trimmed.length > AppConstants.maxNameLength) {
      return 'Name must not exceed ${AppConstants.maxNameLength} characters';
    }

    if (!AppConstants.nameRegex.hasMatch(trimmed)) {
      return 'Name can only contain letters and spaces';
    }

    return null;
  }

  /// Validate mobile number
  static String? validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }

    final trimmed = value.trim().replaceAll(RegExp(r'[^\d]'), '');

    if (trimmed.length != AppConstants.mobileNumberLength) {
      return 'Mobile number must be ${AppConstants.mobileNumberLength} digits';
    }

    if (!AppConstants.mobileRegex.hasMatch(trimmed)) {
      return 'Invalid mobile number';
    }

    return null;
  }

  /// Validate PIN code
  static String? validatePinCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'PIN code is required';
    }

    final trimmed = value.trim();

    if (trimmed.length != AppConstants.pinCodeLength) {
      return 'PIN code must be ${AppConstants.pinCodeLength} digits';
    }

    if (!AppConstants.pinCodeRegex.hasMatch(trimmed)) {
      return 'Invalid PIN code';
    }

    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate acreage
  static String? validateAcreage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Acreage is required';
    }

    final trimmed = value.trim();

    if (!AppConstants.numberRegex.hasMatch(trimmed)) {
      return 'Invalid acreage value';
    }

    final acreage = double.tryParse(trimmed);

    if (acreage == null) {
      return 'Invalid acreage value';
    }

    if (acreage < AppConstants.minAcreage) {
      return 'Acreage must be at least ${AppConstants.minAcreage}';
    }

    if (acreage > AppConstants.maxAcreage) {
      return 'Acreage must not exceed ${AppConstants.maxAcreage}';
    }

    return null;
  }

  /// Validate date (must be future date)
  static String? validateHarvestingDate(DateTime? date) {
    if (date == null) {
      return 'Harvesting date is required';
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (date.isBefore(today)) {
      return 'Harvesting date must be in the future';
    }

    return null;
  }

  /// Validate email (optional, for future use)
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Email is optional
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Invalid email address';
    }

    return null;
  }

  /// Format mobile number for display
  static String formatMobileNumber(String mobile) {
    if (mobile.length == 10) {
      return '${mobile.substring(0, 3)}-${mobile.substring(3, 6)}-${mobile.substring(6)}';
    }
    return mobile;
  }

  /// Clean mobile number (remove formatting)
  static String cleanMobileNumber(String mobile) {
    return mobile.replaceAll(RegExp(r'[^\d]'), '');
  }
}
