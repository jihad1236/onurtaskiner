import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/app_notification.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    required this.notification,
    required this.onTap,
    super.key,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unread = !notification.isRead;
    // The unread background is light in both themes.
    final textColor = unread ? AppColors.lightTextPrimary : null;
    final age = DateTime.now().difference(notification.receivedAt);

    return Material(
      color: unread
          ? AppColors.unreadSurface
          : theme.colorScheme.surfaceContainerHighest,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: Row(
            children: [
              AppAvatar(image: notification.image, radius: 22.r),
              SizedBox(width: 20.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.message,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 14.sp,
                        color: textColor,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      age.inMinutes < 1
                          ? AppStrings.justNow
                          : Formatters.relativeTime(notification.receivedAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: unread ? AppColors.lightTextSecondary : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
