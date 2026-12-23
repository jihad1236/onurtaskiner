import 'package:flutter/material.dart';

/// Small gold outlined button, such as "Add Task".
class OutlinePillButton extends StatelessWidget {
  const OutlinePillButton({
    required this.label,
    required this.onPressed,
    this.icon = Icons.add_circle_outline,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).colorScheme.secondary;

    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: gold,
        side: BorderSide(color: gold),
        shape: const StadiumBorder(),
      ),
      iconAlignment: IconAlignment.end,
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
