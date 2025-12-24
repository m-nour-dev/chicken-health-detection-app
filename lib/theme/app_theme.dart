import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Montserrat',
    colorScheme: ColorScheme.light(
      primary: _primaryColor,
      onPrimary: _primaryTextColor,
      surface: _surfaceColor,
      background: _backgroundColor,
      error: _dangerColor,
      onBackground: _primaryTextColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: _backgroundColor,
      foregroundColor: _primaryTextColor,
      elevation: 0,
      centerTitle: true,
    ),
    scaffoldBackgroundColor: _backgroundColor,
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: _primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _primaryColor,
        side: BorderSide(color: _primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _primaryColor,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: _primaryColor, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      hintStyle: TextStyle(color: _mutedTextColor),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _primaryColor,
      contentTextStyle: TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      behavior: SnackBarBehavior.floating,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _surfaceColor,
      selectedItemColor: _primaryColor,
      unselectedItemColor: _mutedTextColor,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  );

  static const _primaryColor = Color(0xFF19E35A);
  static const _primaryTextColor = Color(0xFF0B1220);
  static const _mutedTextColor = Color(0xFF6B7280);
  static const _surfaceColor = Color(0xFFFFFFFF);
  static const _backgroundColor = Color(0xFFF6F7F4);
  static const _dangerColor = Color(0xFFEF4444);
  static const _successColor = Color(0xFF19E35A);
  static const _successBackgroundColor = Color(0xFFE9F9EF);
  static const _dangerBackgroundColor = Color(0xFFF9EAEA);
  static const double borderRadius = 18.0;

  static Color get successBgColor => _successBackgroundColor;
  static Color get dangerBgColor => _dangerBackgroundColor;
  static Color get successColor => _successColor;
  static Color get dangerColor => _dangerColor;
  static Color get mutedTextColor => _mutedTextColor;
  static Color get primaryTextColor => _primaryTextColor;
}
