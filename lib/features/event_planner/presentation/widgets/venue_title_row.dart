import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/venue.dart';

/// Name, rating and the price button.
class VenueTitleRow extends StatelessWidget {
  const VenueTitleRow({
    required this.venue,
    required this.onSetPrice,
    super.key,
  });

  final Venue venue;
  final VoidCallback onSetPrice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(venue.name, style: theme.textTheme.titleLarge),
                  ),
                  if (venue.isVerified) ...[
                    SizedBox(width: 6.w),
                    AppIcon(
                      AppAssets.iconVerifiedSeal,
                      size: 18.r,
                      keepColors: true,
                    ),
                  ],
                ],
              ),
              Row(
                children: [
                  AppIcon(
                    AppAssets.iconStar,
                    size: 16.r,
                    color: AppColors.secondary,
                  ),
                  SizedBox(width: 4.w),
                  Flexible(
                    child: Text(
                      '${venue.rating.toStringAsFixed(1)} '
                      '(${venue.reviewCount} ${AppStrings.reviews})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: onSetPrice,
          style: OutlinedButton.styleFrom(foregroundColor: gold),
          icon: const AppIcon(AppAssets.iconDollar),
          label: const Text(AppStrings.setPrice),
        ),
      ],
    );
  }
}
