import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system for FarmConnect
/// Uses Poppins for headings and Inter for body text
class AppTextStyles {
  // Display Styles - For hero titles
  static TextStyle display = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle displayOnPrimary = display.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Heading 1 - For page titles
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static TextStyle h1OnPrimary = h1.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Heading 2 - For section headers
  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle h2OnPrimary = h2.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Heading 3 - For subsection headers
  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // Body Large - For important text
  static TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyLargeBold = bodyLarge.copyWith(
    fontWeight: FontWeight.w600,
  );

  static TextStyle bodyLargeOnPrimary = bodyLarge.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Body - For general content
  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyBold = body.copyWith(
    fontWeight: FontWeight.w600,
  );

  static TextStyle bodySecondary = body.copyWith(
    color: AppColors.textSecondary,
  );

  static TextStyle bodyOnPrimary = body.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Caption - For labels and small text
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static TextStyle captionBold = caption.copyWith(
    fontWeight: FontWeight.w600,
  );

  static TextStyle captionOnPrimary = caption.copyWith(
    color: AppColors.textOnPrimary,
  );

  // Button Text
  static TextStyle button = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textOnPrimary,
    letterSpacing: 0.5,
  );

  static TextStyle buttonSmall = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textOnPrimary,
    letterSpacing: 0.5,
  );

  // Input Text
  static TextStyle input = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle inputHint = input.copyWith(
    color: AppColors.textTertiary,
  );

  static TextStyle inputLabel = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static TextStyle inputError = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );

  // Link Text
  static TextStyle link = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  static TextStyle linkLarge = link.copyWith(
    fontSize: 16,
  );

  // Number/Statistics Text
  static TextStyle statNumber = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle statLabel = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
  );

  // Overline Text
  static TextStyle overline = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: 1.5,
  ).copyWith(textBaseline: TextBaseline.alphabetic);
}
