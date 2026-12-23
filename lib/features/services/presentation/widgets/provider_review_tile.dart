import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/provider_review.dart';

class ProviderReviewTile extends StatelessWidget {
  const ProviderReviewTile({required this.review, super.key});

  final ProviderReview review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(radius: 16.r),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.author, style: theme.textTheme.titleMedium),
                    Row(
                      children: [
                        for (var i = 0; i < review.rating; i++)
                          AppIcon(
                            AppAssets.iconStar,
                            size: 12.r,
                            color: AppColors.secondary,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                Formatters.date(review.date),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(review.comment, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
