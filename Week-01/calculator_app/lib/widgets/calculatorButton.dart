import 'package:calculator_app/theme/Apptheme.dart';
import 'package:flutter/material.dart';

class CalculatorButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final Color? textColor;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() {
      _scale = 0.88; 
    });
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _scale = 1.0; 
    });
    widget.onPressed();
  }

  void _onTapCancel() {
    setState(() {
      _scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,

      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 80),
        curve: Curves.easeOut,

        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: widget.color ?? AppTheme.buttonDark,
            borderRadius: BorderRadius.circular(20),

            // subtle shadow = premium feel
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          child: Center(
            child: Text(
              widget.text,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w500,
                color: widget.textColor ?? AppTheme.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
