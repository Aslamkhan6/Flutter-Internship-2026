import 'package:calculator_app/screen/calculatorScreen.dart';
import 'package:calculator_app/theme/Apptheme.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',

      theme: AppTheme.darkTheme, 

      home: const CalculatorScreen(),
    );
  }
}
