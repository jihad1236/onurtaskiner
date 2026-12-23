import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';

class UpgradeBanner extends StatelessWidget {
  const UpgradeBanner({required this.onUpgrade, super.key});

  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: AppColors.premiumGradient,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.upgradeTitle,
            style: textTheme.titleLarge?.copyWith(color: AppColors.white),
          ),
          SizedBox(height: 8.h),
          Text(
            AppStrings.upgradeBody,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.white),
          ),
          SizedBox(height: 12.h),
          FilledButton(
            onPressed: onUpgrade,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: AppColors.white,
            ),
            child: const Text(AppStrings.upgradeNow),
          ),
        ],
      ),
    );
  }
}
