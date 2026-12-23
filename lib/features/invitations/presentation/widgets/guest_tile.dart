import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/guest.dart';
import '../models/guest_status_ui.dart';

class GuestTile extends StatelessWidget {
  const GuestTile({required this.guest, super.key});

  final Guest guest;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          AppAvatar(radius: 20.r),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(guest.name, style: theme.textTheme.bodyLarge),
                Text(guest.address, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          Text(
            guest.status.label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: guest.status.color,
            ),
          ),
        ],
      ),
    );
  }
}
