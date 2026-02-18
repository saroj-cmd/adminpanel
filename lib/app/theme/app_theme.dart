import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final base = ThemeData.light();

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.backgroundBlush,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.maroon,
        secondary: AppColors.maroonDark,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        base.textTheme,
      ).copyWith(
        headlineMedium: GoogleFonts.poppins(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  static TextStyle get brandTitle => GoogleFonts.playfairDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: AppColors.maroonDark,
      );
}

