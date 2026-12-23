import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';

class OverviewHeader extends StatelessWidget {
  const OverviewHeader({
    required this.userName,
    required this.isVerified,
    required this.onProfile,
    required this.onGoPro,
    required this.onNotifications,
    super.key,
  });

  final String userName;
  final bool isVerified;
  final VoidCallback onProfile;
  final VoidCallback onGoPro;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onProfile,
            child: Row(
              children: [
                AppAvatar(image: AppAssets.avatar, radius: 20.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              userName,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          if (isVerified) ...[
                            SizedBox(width: 4.w),
                            const Icon(
                              Icons.verified,
                              size: 16,
                              color: AppColors.info,
                              semanticLabel: AppStrings.verifiedBadge,
                            ),
                          ],
                        ],
                      ),
                      Text(
                        AppStrings.ownerRoleLabel,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!isVerified)
          FilledButton(
            onPressed: onGoPro,
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.secondary,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
            child: const Text(AppStrings.goPro),
          ),
        IconButton(
          onPressed: onNotifications,
          tooltip: AppStrings.notificationTitle,
          icon: AppIcon(
            AppAssets.iconNotification,
            color: theme.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
