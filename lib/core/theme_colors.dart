import 'package:flutter/material.dart';

enum TypeColors { blue, red, green, yellow }

class ThemeColors {
  static final Map<TypeColors, ThemeData> themes = {
    TypeColors.blue: _buildTheme(
      seedColor: Color(0xFF4284FF),
      scaffoldColor: Color(0xFF85ADF8),
      headerColor: Color(0xFF183F86),
    ),
    TypeColors.red: _buildTheme(
      seedColor: Color(0xFFFF2929),
      scaffoldColor: Color(0xFFFF6666),
      headerColor: Color.fromARGB(255, 99, 13, 13),
    ),
    TypeColors.green: _buildTheme(
      seedColor: Color(0xFF5AFFA4),
      scaffoldColor: Color(0xFFA0FFCB),
      headerColor: Color.fromARGB(255, 5, 102, 49),
    ),
    TypeColors.yellow: _buildTheme(
      seedColor: Color(0xFFFFE13A),
      scaffoldColor: Color(0xFFFFEA72),
      headerColor: Color.fromARGB(255, 202, 108, 0),
    ),
  };

  static ThemeData _buildTheme({
    required Color seedColor,
    required Color scaffoldColor,
    required Color headerColor,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness:
          ThemeData.estimateBrightnessForColor(seedColor) == Brightness.dark
          ? Brightness.light
          : Brightness.light,
    );

    return ThemeData(
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: headerColor,
        foregroundColor: colorScheme.onPrimary,
        centerTitle: true,
      ),
      scaffoldBackgroundColor: scaffoldColor,

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      textTheme: TextTheme(
        headlineMedium: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: colorScheme.onSurface),
      ),

      useMaterial3: true,
    );
  }

  static ThemeData getTheme(TypeColors themeType) {
    return themes[themeType] ?? themes[TypeColors.blue]!;
  }
}
