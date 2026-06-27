import 'package:flutter/material.dart';

class AppTheme {
  
  static const Color primaryGreen = Color.fromARGB(255, 87, 183, 58);
  static const Color softTeal = Color.fromARGB(255, 58, 164, 183);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    
    colorScheme: const ColorScheme.light(
      primary: primaryGreen,
      secondary: softTeal,
      surface: Colors.white,
    ),

    scaffoldBackgroundColor: Colors.white,

    
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: primaryGreen,
      foregroundColor: Colors.white,
    ),

    
    cardTheme:  CardThemeData(
      color: Colors.white,
      elevation: 10,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
    ),

    // 🎯 Text styling
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Colors.black87,
      ),
    ),

    // 🎯 Chip theme (skills section)
    chipTheme: ChipThemeData(
      backgroundColor: primaryGreen.withValues(alpha:0.1),
      labelStyle: const TextStyle(
        color: primaryGreen,
        fontWeight: FontWeight.w500,
      ),
      side: const BorderSide(color: primaryGreen),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),

    // 🎯 Button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 12,
        ),
      ),
    ),
  );
}