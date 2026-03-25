import 'package:flutter/material.dart';

class AppTheme {
  // Brand color
  static const Color primary = Color(0xFF5C4FCF);
  static const Color primaryLight = Color(0xFF7B6FD8);
  static const Color primaryDark = Color(0xFF3D31A8);

  // Backgrounds
  static const Color bgPage = Color(0xFFF2F2F7);
  static const Color bgCard = Color(0xFFFFFFFF);
  static const Color bgAppBar = Color(0xFF5C4FCF);

  // Text
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF6C6C70);
  static const Color textTertiary = Color(0xFFAEAEB2);
  static const Color textOnPrimary = Colors.white;

  // Border
  static const Color border = Color(0xFFE5E5EA);
  static const Color borderLight = Color(0xFFF2F2F7);

  // Semantic
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9500);
  static const Color error = Color(0xFFFF3B30);
  static const Color badge = Color(0xFFFF3B30);

  // Radius
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary),
    scaffoldBackgroundColor: bgPage,
    fontFamily: 'SF Pro Display',
    appBarTheme: const AppBarTheme(
      backgroundColor: bgAppBar,
      foregroundColor: textOnPrimary,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: textOnPrimary,
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
