
import 'package:flutter/material.dart';

class ThemeConfig {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: const Color(0xFFEEB011),
      scaffoldBackgroundColor: const Color(0xFFF8FFFE), // Verde pastel muy suave
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: const Color(0xFFEEB011), // Naranja principal
        secondary: const Color(0xFFA8D8A8), // Verde pastel suave
        surface: Colors.white,
        onSurface: const Color(0xFF2D5016), // Verde oscuro para texto
        onPrimary: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF8FFFE),
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Color(0xFF2D5016),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(
          color: Color(0xFF2D5016),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: const Color(0xFFEEB011),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFA8D8A8), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFA8D8A8), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFEEB011), width: 1),
        ),
        labelStyle: TextStyle(
          color: Color(0xFF2D5016),
          fontSize: 16,
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: Color(0xFF2D5016),
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: TextStyle(
          color: Color(0xFF2D5016),
          fontSize: 16,
        ),
      ),
    );
  }
}
