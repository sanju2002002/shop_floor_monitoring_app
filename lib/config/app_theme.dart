import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Define the new dark core color palette
class AppColors {
  static const Color primaryDark = Color(0xFF1E1E2C); // Deep Charcoal/Dark Blue
  static const Color accentBlue = Color(0xFF4A90E2); // Bright Accent Blue
  static const Color successGreen = Color(0xFF00C49F);
  static const Color warningYellow = Color(0xFFFFC600);
  static const Color dangerRed = Color(0xFFF44336);
  static const Color background = Color(0xFF13131F); // Very Dark Background
  static const Color cardColor = Color(
    0xFF252535,
  ); // Slightly Lighter Card Surface
  static const Color textColor = Colors.white;

  static Color? get primaryBlue => null;
}

// Get the color based on OEE percentage (unchanged logic)
Color getOeeColor(double oee) {
  if (oee >= 0.85) return AppColors.successGreen;
  if (oee >= 0.65) return AppColors.warningYellow;
  return AppColors.dangerRed;
}

final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark, // Set to dark mode
  primaryColor: AppColors.accentBlue,
  scaffoldBackgroundColor: AppColors.background,
  fontFamily:
      GoogleFonts.robotoCondensed().fontFamily, // Use a modern, condensed font
  colorScheme: ColorScheme.dark(
    primary: AppColors.accentBlue,
    secondary: AppColors.accentBlue,
    background: AppColors.background,
    surface: AppColors.cardColor,
  ),
  cardTheme: CardThemeData(
    elevation: 8, // Higher elevation for depth
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ), // Rounder corners
    color: AppColors.cardColor,
    margin: const EdgeInsets.only(bottom: 16),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primaryDark,
    foregroundColor: AppColors.textColor,
    elevation: 0,
    centerTitle: false, // Modern UIs usually align titles left
  ),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      color: AppColors.textColor,
      fontWeight: FontWeight.bold,
      fontSize: 24,
    ),
    titleMedium: TextStyle(color: Colors.white70, fontSize: 16),
    titleLarge: TextStyle(
      color: AppColors.textColor,
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
  ),
);
