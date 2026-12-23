import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/service_provider.dart';
import 'icon_text.dart';
import 'provider_name.dart';

class ProviderTile extends StatelessWidget {
  const ProviderTile({required this.provider, required this.onTap, super.key});

  final ServiceProvider provider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppAvatar(image: provider.avatar, radius: 16.r),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProviderName(provider: provider),
                    SizedBox(height: 4.h),
                    IconText(
                      icon: AppAssets.iconLocationSmall,
                      text: provider.city,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      Formatters.currency(provider.price),
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      child: Row(
                        children: [
                          Text(
                            provider.rating.toStringAsFixed(1),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          AppIcon(
                            AppAssets.iconStar,
                            size: 12.r,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Text(
                        AppStrings.providerViewDetails,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: gold,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      AppIcon(
                        AppAssets.iconArrowForward,
                        size: 14.r,
                        color: gold,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
