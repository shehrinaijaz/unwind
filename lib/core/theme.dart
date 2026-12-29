import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const deepPurple = Color(0xFF5A4A8C); // buttons
  static const ink = Color(0xFF4A3F78); // headings
  static const inkSoft = Color(0xFF6E6591); // body text
  static const glass = Color(0xD9FFFFFF); // cards (white ~85%)
  static const glassBorder = Color(0x99FFFFFF);
  static const selectedBorder = Color(0xFF9C8BD1);
}

class AppText {
  /// Plain "lining" numbers (1 2 3 ...). Cormorant Garamond and Raleway draw
  /// numbers old-style by default, where "1" looks like a small capital "I".
  /// Every text style of the app carries this feature so digits stay clear.
  static const List<FontFeature> lining = [FontFeature.liningFigures()];

  /// Headings - Cormorant Garamond (same as the design)
  static TextStyle heading(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
        height: 1.1,
        fontFeatures: lining,
      );

  /// Letter-spaced UNWIND logo text
  static TextStyle logo(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
        letterSpacing: size * 0.38,
        fontFeatures: lining,
      );

  /// Body - DM Sans
  static TextStyle body(double size,
          {Color color = AppColors.inkSoft, FontWeight weight = FontWeight.w400}) =>
      GoogleFonts.dmSans(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.45,
        fontFeatures: lining,
      );
}
