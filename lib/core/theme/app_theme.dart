import 'package:flutter/material.dart';

class _AppColors {
  // cores primárias
  static const Color _primaryLight = Color(0xFFFF6EB4); // cor primária clara
  static const Color _primaryDark = Color(0xFFC21897); // cor primária escura

  // cores de fundo
  static const Color _backgroundLight = Color(0xFFFFFFFF); // fundo claro
  static const Color _backgroundDark = Color(0xFF000000); // fundo escuro

  // cores de superfície
  static const Color _surfaceLight = Color(0xFFF5F5F5); // superfície clara
  static const Color _surfaceDark = Color(0xFF121212); // superfície escura
  
  // cores de texto padrão
  static const Color _textLight = _backgroundDark;
  static const Color _textDark = _backgroundLight;
}

class AppColors {
  static Color primary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? _AppColors._primaryDark
          : _AppColors._primaryLight;

  static Color background(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? _AppColors._backgroundDark
          : _AppColors._backgroundLight;
  
  static Color backgroundInvert(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? _AppColors._backgroundLight
          : _AppColors._backgroundDark;

  static Color surface(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? _AppColors._surfaceDark
          : _AppColors._surfaceLight;

  static Color text(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? _AppColors._backgroundLight
          : _AppColors._backgroundDark;
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _AppColors._primaryLight,
    scaffoldBackgroundColor: _AppColors._backgroundLight,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _AppColors._textLight),
      bodyMedium: TextStyle(color: _AppColors._textLight),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _AppColors._backgroundLight,
      foregroundColor: _AppColors._textLight,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.light(
      primary: _AppColors._primaryLight,
      secondary: _AppColors._textLight,
      background: _AppColors._backgroundLight,
      onPrimary: _AppColors._backgroundLight,
      onSecondary: _AppColors._backgroundLight,
      onBackground: _AppColors._textLight,
      surface: _AppColors._surfaceLight,
      onSurface: _AppColors._textLight,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: _AppColors._primaryDark,
    scaffoldBackgroundColor: _AppColors._backgroundDark,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _AppColors._textDark),
      bodyMedium: TextStyle(color: _AppColors._textDark),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _AppColors._backgroundDark,
      foregroundColor: _AppColors._primaryDark,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.dark(
      primary: _AppColors._primaryDark,
      secondary: _AppColors._textDark,
      background: _AppColors._backgroundDark,
      onPrimary: _AppColors._backgroundDark,
      onSecondary: _AppColors._textDark,
      onBackground: _AppColors._textDark,
      surface: _AppColors._surfaceDark,
      onSurface: _AppColors._textDark,
    ),
  );
  static bool currentMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}
