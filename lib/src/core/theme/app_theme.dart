
import 'package:flutter/material.dart';

class AppTheme {
  // Colores
  static const Color primary = Color(0xFF0E1534);
  static const Color accent = Color(0xFF5A6BF8);
  static const Color background = Color(0xFFF5F5F5);
  static const Color onPrimary = Colors.white;
  static const Color onBackground = Colors.black;
  static const Color error = Colors.redAccent;

  // Estilos de Texto
  static const TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
      color: onBackground,
    ),
    bodyLarge: TextStyle(
      fontSize: 16.0,
      color: onBackground,
    ),
    labelLarge: TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.bold,
      color: onPrimary,
    ),
  );

  // Tema de la Aplicación
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        secondary: accent,
        background: background,
        error: error,
        onPrimary: onPrimary,
        onBackground: onBackground,
      ),
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        centerTitle: true,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: primary, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: error, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: error, width: 2.0),
        ),
        labelStyle: const TextStyle(color: Colors.black54),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          backgroundColor: primary,
          foregroundColor: onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: textTheme.labelLarge,
        ),
      ),
    );
  }
}

// Constantes de espaciado para mantener consistencia
class AppSpacing {
  static const double small = 8.0;
  static const double medium = 16.0;
  static const double large = 24.0;

  static const SizedBox verticalSmall = SizedBox(height: small);
  static const SizedBox verticalMedium = SizedBox(height: medium);
  static const SizedBox verticalLarge = SizedBox(height: large);

  static const SizedBox horizontalSmall = SizedBox(width: small);
  static const SizedBox horizontalMedium = SizedBox(width: medium);
  static const SizedBox horizontalLarge = SizedBox(width: large);
}
