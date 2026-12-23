import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/nav_tab.dart';
import '../models/shell_tab.dart';
import 'shell_nav_item.dart';

class ShellNavBar<T extends NavTab> extends StatelessWidget {
  const ShellNavBar({
    required this.selected,
    required this.onSelected,
    this.tabs = ShellTab.values,
    super.key,
  });

  final T selected;
  final ValueChanged<T> onSelected;
  final List<NavTab> tabs;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: isDark ? AppColors.darkNavBar : AppColors.lightSurfaceVariant,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (final tab in tabs)
              Expanded(
                child: ShellNavItem(
                  tab: tab,
                  isSelected: tab == selected,
                  onTap: () => onSelected(tab as T),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
