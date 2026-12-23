import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/shell_tab.dart';
import 'shell_nav_item.dart';

class ShellNavBar extends StatelessWidget {
  const ShellNavBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final ShellTab selected;
  final ValueChanged<ShellTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: isDark ? AppColors.darkNavBar : AppColors.lightSurfaceVariant,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (final tab in ShellTab.values)
              Expanded(
                child: ShellNavItem(
                  tab: tab,
                  isSelected: tab == selected,
                  onTap: () => onSelected(tab),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
