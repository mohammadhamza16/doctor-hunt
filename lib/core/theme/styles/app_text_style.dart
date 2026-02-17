import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  // Font Family
  static const String fontFamily = 'Rubik';

  // ============ HEADING STYLES ============
  /// Large heading - 28px, Bold, used for page titles
  static final TextStyle heading1 = GoogleFonts.rubik(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );

  /// Medium heading - 24px, SemiBold, used for section titles
  static final TextStyle heading2 = GoogleFonts.rubik(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  /// Small heading - 20px, SemiBold, used for subsection titles
  static final TextStyle heading3 = GoogleFonts.rubik(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  /// Extra small heading - 18px, SemiBold
  static final TextStyle heading4 = GoogleFonts.rubik(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );

  // ============ DISPLAY STYLES ============
  static final TextStyle displayLarge = GoogleFonts.rubik(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
  );

  static final TextStyle displayMedium = GoogleFonts.rubik(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  static final TextStyle displaySmall = GoogleFonts.rubik(
    fontSize: 18,
    fontWeight: FontWeight.w400,
  );

  // ============ BODY STYLES ============
  /// Large body text - 16px, Normal, for main content
  static final TextStyle bodyText1 = GoogleFonts.rubik(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: -0.1,
  );

  /// Medium body text - 14px, Normal, for secondary content
  static final TextStyle bodyText2 = GoogleFonts.rubik(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: -0.05,
  );

  /// Small body text - 12px, Normal, for tertiary content
  static final TextStyle bodySmall = GoogleFonts.rubik(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0,
  );

  // ============ BUTTON & LABEL STYLES ============
  /// Button text - 16px, Medium, white color
  static final TextStyle buttonText = GoogleFonts.rubik(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  /// Large button text - 18px, Medium
  static final TextStyle buttonTextLarge = GoogleFonts.rubik(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  /// Small button text - 14px, Medium
  static final TextStyle buttonTextSmall = GoogleFonts.rubik(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Label text - 12px, SemiBold
  static final TextStyle label = GoogleFonts.rubik(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  // ============ CAPTION & HELPER STYLES ============
  /// Caption text - 11px, Normal, for hints and helper text
  static final TextStyle caption = GoogleFonts.rubik(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    letterSpacing: 0,
  );

  /// Extra small text - 10px, Normal
  static final TextStyle captionSmall = GoogleFonts.rubik(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    letterSpacing: 0,
  );

  // ============ SPECIAL STYLES ============
  /// App bar title style
  static final TextStyle appBarTitle = GoogleFonts.rubik(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  /// Tab text style
  static final TextStyle tabLabel = GoogleFonts.rubik(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  /// Error text style - for error messages
  static final TextStyle error = GoogleFonts.rubik(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Helper text style - for input hints
  static final TextStyle helperText = GoogleFonts.rubik(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0,
  );
}
