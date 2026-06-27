import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  final String label;

  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Chip(
      label: Text(label),
      backgroundColor: primaryColor.withValues(alpha: 0.15),
      labelStyle: TextStyle(color: primaryColor, fontWeight: FontWeight.w500),
      side: BorderSide(color: primaryColor),
    );
  }
}
