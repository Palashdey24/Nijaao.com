import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  static TextStyle get headingDisplay => GoogleFonts.playfairDisplay(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        color: AppColors.textCharcoal,
        height: 1.2,
      );

  static TextStyle get heading1 => GoogleFonts.playfairDisplay(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textCharcoal,
        height: 1.25,
      );

  static TextStyle get heading2 => GoogleFonts.playfairDisplay(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textCharcoal,
        height: 1.3,
      );

  static TextStyle get heading3 => GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textCharcoal,
        height: 1.35,
      );

  static TextStyle get bodyLarge => GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.textCharcoal,
        height: 1.5,
      );

  static TextStyle get bodyMedium => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.textCharcoal,
        height: 1.5,
      );

  static TextStyle get bodySmall => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.textMutedGreyGreen,
        height: 1.4,
      );

  static TextStyle get labelButton => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: AppColors.textWhite,
      );

  static TextStyle get bengaliHeading => GoogleFonts.hindSiliguri(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: AppColors.textCharcoal,
      );

  static TextStyle get bengaliBody => GoogleFonts.hindSiliguri(
        fontSize: 15,
        fontWeight: FontWeight.normal,
        color: AppColors.textCharcoal,
      );
}
