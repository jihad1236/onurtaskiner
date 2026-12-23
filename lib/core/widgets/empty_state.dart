import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../responsive/sizer.dart';
import 'app_icon.dart';

/// Shown when a list has nothing in it.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    this.message,
    this.icon = AppAssets.iconChecklist,
    this.action,
    super.key,
  });

  final String title;
  final String? message;
  final String icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.r),
        child: Column(
          children: [
            CircleAvatar(
              radius: 72.r,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              child: AppIcon(icon, size: 64.r),
            ),
            SizedBox(height: 24.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (message != null) ...[
              SizedBox(height: 8.h),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (action != null) ...[SizedBox(height: 24.h), action!],
          ],
        ),
      ),
    );
  }
}
