import 'package:flutter/material.dart';


class BuildInfoRow extends StatelessWidget {
  final IconData? icon;
  final String text;

  const BuildInfoRow({
    super.key,
    this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            color: primaryColor,
            size: 20,
          ),
          const SizedBox(width: 12),
        ],

        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}