import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF111511);
  static const Color surface = Color(0xFF1E241E);
  static const Color inputFill = Color(0xFF283228);
  static const Color primaryGreen = Color(0xFF1ED760);
  static const Color buttonGreen = Color(0xFF27C854);
  static const Color cardGreenStart = Color(0xFF357A46);
  static const Color cardGreenEnd = Color(0xFF23522F);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFF8E9B8E);
  static const Color linkBlue = Color(0xFF3B82F6);

  static const Color chillCyan = Color(0xFF67E8F9);
  static const Color focusMint = Color(0xFF6EE7B7);
  static const Color workoutLime = Color(0xFF65A30D);
  static const Color newReleasesSlate = Color(0xFF374137);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primaryGreen,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryGreen,
        secondary: AppColors.buttonGreen,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: AppColors.textWhite,
        displayColor: AppColors.textWhite,
      ),
      useMaterial3: true,
    );
  }
}
