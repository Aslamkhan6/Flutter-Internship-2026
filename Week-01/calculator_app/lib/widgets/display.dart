import 'package:calculator_app/theme/Apptheme.dart';
import 'package:flutter/material.dart';

class Display extends StatelessWidget {
  final String expression;
  final String result;

  const Display({super.key, required this.expression, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: AppTheme.background,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,

        children: [
          // Expression
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                expression,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 28,
                  color: AppTheme.textSecondary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Result
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                result,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
