import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1DC790);
  static const Color primaryLight = Color(0xFFE8F8F3);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textGrey = Color(0xFF8A8A9A);
  static const Color starColor = Color(0xFFFFB800);
  static const Color heartRed = Color(0xFFFF4D6A);
  static const Color background = Color(0xFFF5F7FA);

  static ThemeData get lightTheme => ThemeData(
        fontFamily: 'Nunito',
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: textDark),
          titleTextStyle: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            fontFamily: 'Nunito',
          ),
        ),
      );
}