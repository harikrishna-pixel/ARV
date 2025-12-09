import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette
  static const Color primaryBlack = Color(0xFF000000);
  static const Color primaryWhite = Color(0xFFFFFFFF);
  static const Color blackishGrey = Color(0xFF1A1A1A);
  static const Color darkGrey = Color(0xFF2C2C2C);
  static const Color lightGrey = Color(0xFF3A3A3A);

  // Theme Data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primaryBlack,
      primaryColor: primaryBlack,
      colorScheme: const ColorScheme.dark(
        primary: primaryWhite,
        secondary: blackishGrey,
        surface: blackishGrey,
        background: primaryBlack,
        error: Colors.red,
        onPrimary: primaryBlack,
        onSecondary: primaryWhite,
        onSurface: primaryWhite,
        onBackground: primaryWhite,
        onError: primaryWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryWhite),
      ),
      // cardTheme: CardTheme(
      //   color: blackishGrey,
      //   elevation: 8,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(16),
      //   ),
      // ),
    );
  }
}
