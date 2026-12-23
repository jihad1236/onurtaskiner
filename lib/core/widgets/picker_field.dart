import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../responsive/sizer.dart';
import 'app_icon.dart';

/// A tappable field that opens a date or time picker.
class PickerField extends StatelessWidget {
  const PickerField({
    required this.icon,
    required this.caption,
    required this.value,
    required this.onTap,
    super.key,
  });

  final String icon;
  final String caption;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.all(12.r),
          child: Row(
            children: [
              AppIcon(icon, color: gold, size: 20),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(caption, style: theme.textTheme.bodySmall),
                    Text(
                      value,
                      style: theme.textTheme.labelLarge?.copyWith(color: gold),
                    ),
                  ],
                ),
              ),
              const AppIcon(AppAssets.iconChevronDown, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
