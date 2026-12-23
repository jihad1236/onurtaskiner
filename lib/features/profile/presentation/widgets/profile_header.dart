import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/user_profile.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.profile, super.key});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        AppAvatar(image: profile.image, radius: 62.r),
        SizedBox(height: 16.h),
        Text(profile.fullName, style: textTheme.titleLarge),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(AppAssets.iconLocationSmall, size: 14),
            SizedBox(width: 4.w),
            Flexible(
              child: Text(
                '${profile.city}, ${profile.country}',
                style: textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
