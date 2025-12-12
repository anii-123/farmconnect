import 'package:flutter/material.dart';

/// Agriculture-themed color palette for FarmConnect
class AppColors {
  // Primary Colors - Fresh Green (represents growth)
  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primaryContainer = Color(0xFFC8E6C9);

  // Secondary Colors - Warm Orange (represents harvest)
  static const Color secondary = Color(0xFFFF9800);
  static const Color secondaryLight = Color(0xFFFFB74D);
  static const Color secondaryDark = Color(0xFFF57C00);
  static const Color secondaryContainer = Color(0xFFFFE0B2);

  // Accent Colors - Sky Blue (represents water/irrigation)
  static const Color accent = Color(0xFF03A9F4);
  static const Color accentLight = Color(0xFF4FC3F7);
  static const Color accentDark = Color(0xFF0288D1);
  static const Color accentContainer = Color(0xFFB3E5FC);

  // Background Colors
  static const Color background = Color(0xFFFAFAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);

  // Status Colors
  static const Color error = Color(0xFFE53935);
  static const Color errorLight = Color(0xFFEF5350);
  static const Color success = Color(0xFF66BB6A);
  static const Color successLight = Color(0xFF81C784);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFF000000);

  // Divider & Border Colors
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFBDBDBD);
  static const Color borderLight = Color(0xFFEEEEEE);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowHeavy = Color(0x4D000000);

  // Overlay Colors
  static const Color overlayLight = Color(0x0A000000);
  static const Color overlayMedium = Color(0x1F000000);
  static const Color overlayDark = Color(0x52000000);

  // Crop-specific colors for visual coding
  static const Color cropWheat = Color(0xFFFFD54F);
  static const Color cropRice = Color(0xFFAED581);
  static const Color cropCorn = Color(0xFFFFB74D);
  static const Color cropPotato = Color(0xFFBCAAA4);
  static const Color cropTomato = Color(0xFFE57373);
  static const Color cropOnion = Color(0xFFBA68C8);
  static const Color cropCotton = Color(0xFFEEEEEE);
  static const Color cropSugarcane = Color(0xFF81C784);

  /// Get color for specific crop
  static Color getCropColor(String cropName) {
    switch (cropName.toLowerCase()) {
      case 'wheat':
        return cropWheat;
      case 'rice':
        return cropRice;
      case 'corn':
      case 'maize':
        return cropCorn;
      case 'potato':
        return cropPotato;
      case 'tomato':
        return cropTomato;
      case 'onion':
        return cropOnion;
      case 'cotton':
        return cropCotton;
      case 'sugarcane':
        return cropSugarcane;
      default:
        return primary;
    }
  }
}
