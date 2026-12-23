import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
    this.highlighted = false,
    super.key,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final Widget? trailing;

  /// Gold text, for "Log out".
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 2.h),
      shape: highlighted
          ? null
          : Border(bottom: BorderSide(color: theme.colorScheme.outline)),
      leading: AppIcon(icon, color: gold, size: 18),
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: highlighted ? gold : null,
        ),
      ),
      trailing: trailing,
    );
  }
}
