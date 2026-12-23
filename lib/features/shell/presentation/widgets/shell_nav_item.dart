import 'package:flutter/material.dart';

import '../../../../core/widgets/app_icon.dart';
import '../models/nav_tab.dart';

class ShellNavItem extends StatelessWidget {
  const ShellNavItem({
    required this.tab,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final NavTab tab;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected
        ? theme.bottomNavigationBarTheme.selectedItemColor ??
              theme.colorScheme.secondary
        : theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (tab.symbol case final symbol?)
                Icon(symbol, color: color)
              else
                AppIcon(tab.icon!, color: color),
              const SizedBox(height: 4),
              Text(
                tab.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
