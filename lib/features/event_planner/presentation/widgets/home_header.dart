import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.name,
    required this.location,
    required this.onGoPro,
    required this.onNotifications,
    super.key,
  });

  final String name;
  final String location;
  final VoidCallback onGoPro;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        CircleAvatar(
          radius: 24.r,
          backgroundImage: const AssetImage(AppAssets.avatar),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              Text(
                location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        FilledButton(
          onPressed: onGoPro,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: theme.colorScheme.onSecondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          child: const Text(AppStrings.goPro),
        ),
        IconButton(
          onPressed: onNotifications,
          color: theme.colorScheme.secondary,
          icon: const AppIcon(AppAssets.iconNotification),
        ),
      ],
    );
  }
}
