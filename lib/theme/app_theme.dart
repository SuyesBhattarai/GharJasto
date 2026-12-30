import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primary = Colors.deepOrange;
  static const Color accent = Colors.teal;
  static const Color secondary = Colors.brown;
  static const Color success = Colors.green;
  static final Color surface = Colors.amber[50]!;

  static ThemeData get light {
    return ThemeData(
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: accent,
      ),
      scaffoldBackgroundColor: Colors.white,
      useMaterial3: true,
    );
  }
}