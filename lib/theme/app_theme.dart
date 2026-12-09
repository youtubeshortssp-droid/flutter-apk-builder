import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFF6366F1);
  static const secondary = Color(0xFF06B6D4);
  static const success = Color(0xFF10B981);

  static ThemeData light() => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: primary,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      );
}
