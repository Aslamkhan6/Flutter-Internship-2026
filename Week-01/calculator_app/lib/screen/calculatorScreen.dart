import 'package:calculator_app/service/calculatorLogic.dart';
import 'package:calculator_app/theme/Apptheme.dart';
import 'package:calculator_app/widgets/calculatorButton.dart';
import 'package:flutter/material.dart';

import '../widgets/display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic logic = CalculatorLogic();

  String result = "0";

  final List<String> buttons = [
    "AC",
    "⌫",
    "%",
    "÷",
    "7",
    "8",
    "9",
    "×",
    "4",
    "5",
    "6",
    "-",
    "1",
    "2",
    "3",
    "+",
    "0",
    ".",
    "=",
  ];

  void onButtonPressed(String button) {
    setState(() {
      if (button == "AC") {
        logic.clear();
        result = "0";
      } else if (button == "⌫") {
        logic.backspace();
      } else if (button == "=") {
        result = logic.calculate();
      } else {
        logic.addInput(button);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(title: const Text("Calculator")),

      body: Column(
        children: [
          // DISPLAY
          Expanded(
            flex: 2,
            child: Display(expression: logic.expression, result: result),
          ),

          // BUTTONS
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: buttons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final button = buttons[index];

                  return CalculatorButton(
                    text: button,
                    onPressed: () => onButtonPressed(button),
                    color: _getButtonColor(button),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getButtonColor(String button) {
    if (button == "AC") {
      return AppTheme.danger;
    } else if (button == "=") {
      return AppTheme.primary;
    } else if (button == "⌫") {
      return Colors.orange;
    } else if (button == "+" ||
        button == "-" ||
        button == "×" ||
        button == "÷") {
      return AppTheme.secondary;
    } else {
      return AppTheme.buttonDark;
    }
  }
}
