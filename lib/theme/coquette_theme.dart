import 'package:flutter/material.dart';

class CoquetteTheme {
  static const Color primaryPink = Color(0xFFFFC1DC);
  static const Color softPink = Color(0xFFFFE4F2);
  static const Color accentLilac = Color(0xFFE1CCFF);
  static const Color darkText = Color(0xFF3A2E3F);

  static ThemeData themeData = ThemeData(
    useMaterial3: true,

    // Background utama
    scaffoldBackgroundColor: softPink,

    // Skema warna utama (pengganti primaryColor)
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryPink,
      background: softPink,
    ),

    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: softPink,
      foregroundColor: darkText,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: darkText,
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: softPink,
      selectedItemColor: darkText,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
    ),

    // ❗ INI YANG TADI ERROR – sudah dibenerin
    cardTheme: CardThemeData(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: primaryPink, width: 1),
      ),
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: primaryPink,
      contentTextStyle: TextStyle(color: darkText),
    ),
  );
}
