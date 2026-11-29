import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final int flex;

  const CalcButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? scheme.surfaceContainerHighest,
            foregroundColor: textColor ?? scheme.onSurface,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: const StadiumBorder(),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 26),
          ),
        ),
      ),
    );
  }
}