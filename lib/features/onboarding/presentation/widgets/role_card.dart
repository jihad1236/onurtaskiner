import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';

/// Selectable role row. The selected one is outlined.
class RoleCard extends StatelessWidget {
  const RoleCard({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(16.r);

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              width: 3,
              color: isSelected ? colors.primary : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.secondary,
                foregroundColor: colors.onSecondary,
                child: AppIcon(icon, size: 24.r),
              ),
              SizedBox(width: 12.w),
              Expanded(child: Text(label, style: theme.textTheme.titleMedium)),
            ],
          ),
        ),
      ),
    );
  }
}
