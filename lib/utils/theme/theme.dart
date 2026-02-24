import 'package:flutter/material.dart';
import '../constants/colors.dart';

class FayziqTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: TColors.lightBackground,
    primaryColor: TColors.primary,
    appBarTheme: const AppBarTheme(
      backgroundColor: TColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: TColors.buttonPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}
