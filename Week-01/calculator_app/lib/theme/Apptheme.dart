import 'package:flutter/material.dart';

class AppTheme {
 
  static const Color background = Color(0xFF0B0F14);


  static const Color surface = Color(0xFF151B23);


  static const Color primary = Color(0xFF4DA3FF);

  
  static const Color secondary = Color(0xFFFFB74D);

  static const Color danger = Color(0xFFFF5C5C);


  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;


  static const Color buttonDark = Color(0xFF1C2430);
  static const Color buttonLight = Color(0xFF263241);

  
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,

    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: textPrimary),
    ),
  );
}
