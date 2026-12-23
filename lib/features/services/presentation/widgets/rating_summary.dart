import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/provider_profile.dart';

/// Average rating and how the stars are spread.
class RatingSummary extends StatelessWidget {
  const RatingSummary({required this.profile, super.key});

  final ProviderProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const gold = AppColors.secondary;

    return Column(
      children: [
        AppIcon(AppAssets.iconStar, size: 24.r, color: gold),
        Text(
          '${profile.provider.rating.toStringAsFixed(1)} '
          '(${profile.reviewCount})',
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: 8.h),
        for (final (index, share) in profile.starShares.indexed)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 3.h),
            child: Row(
              children: [
                SizedBox(
                  width: 12.w,
                  child: Text(
                    '${5 - index}',
                    style: theme.textTheme.labelSmall,
                  ),
                ),
                AppIcon(AppAssets.iconStar, size: 12.r, color: gold),
                SizedBox(width: 8.w),
                Expanded(
                  child: LinearProgressIndicator(
                    value: share,
                    color: gold,
                    minHeight: 4.h,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(
                  width: 40.w,
                  child: Text(
                    '${(share * 100).round()}%',
                    textAlign: TextAlign.end,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
