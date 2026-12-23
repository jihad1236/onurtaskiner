import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';

/// Explains the calendar's colours.
class AvailabilityLegend extends StatelessWidget {
  const AvailabilityLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        for (final (label, color) in [
          (AppStrings.hireBooked, theme.disabledColor),
          (AppStrings.hireSelected, theme.colorScheme.secondary),
        ]) ...[
          Container(width: 10.r, height: 10.r, color: color),
          SizedBox(width: 6.w),
          Text(label, style: theme.textTheme.bodySmall),
          SizedBox(width: 16.w),
        ],
      ],
    );
  }
}
