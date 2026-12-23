import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/provider_profile.dart';
import 'provider_review_tile.dart';
import 'rating_summary.dart';
import 'review_form.dart';

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({required this.profile, super.key});

  final ProviderProfile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RatingSummary(profile: profile),
        SizedBox(height: 16.h),
        ReviewForm(providerId: profile.provider.id),
        SizedBox(height: 8.h),
        Text(
          AppStrings.reviewsTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        SizedBox(height: 12.h),
        for (final review in profile.reviews)
          ProviderReviewTile(review: review),
      ],
    );
  }
}
