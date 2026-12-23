import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';

/// A gold icon and title above one group of filter controls.
class FilterSection extends StatelessWidget {
  const FilterSection({
    required this.icon,
    required this.title,
    required this.child,
    super.key,
  });

  final String icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppIcon(icon, size: 20, color: theme.colorScheme.secondary),
              SizedBox(width: 8.w),
              Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
            ],
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.only(left: 28.w),
            child: child,
          ),
        ],
      ),
    );
  }
}
