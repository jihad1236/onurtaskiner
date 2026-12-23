import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Section title with an optional text action on the right.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    this.actionIcon,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? actionIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
        if (actionLabel != null)
          TextButton.icon(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.isTinted
                  ? theme.colorScheme.onSurface
                  : theme.colorScheme.secondary,
            ),
            iconAlignment: IconAlignment.end,
            icon: actionIcon == null ? null : AppIcon(actionIcon!, size: 16),
            label: Text(actionLabel!),
          ),
      ],
    );
  }
}
