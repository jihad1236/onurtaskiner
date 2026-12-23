import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/venue_review.dart';

class ReviewTile extends StatelessWidget {
  const ReviewTile({required this.review, super.key});

  final VenueReview review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: theme.colorScheme.outline,
            ),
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
                          size: 14.r,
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
    );
  }
}
