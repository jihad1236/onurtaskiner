import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/owner_revenue.dart';

class OwnerRevenueCard extends StatelessWidget {
  const OwnerRevenueCard({required this.revenue, super.key});

  final OwnerRevenue revenue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final label = textTheme.bodySmall?.copyWith(color: AppColors.white);
    final amount = textTheme.titleLarge?.copyWith(color: AppColors.white);
    String money(int value) =>
        Formatters.currency(value.toDouble()).replaceAll('.00', '');

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: AppColors.revenueGradient,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.totalRevenue, style: label),
                    Text(
                      money(revenue.total),
                      style: textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const AppIcon(
                AppAssets.iconTrendingUp,
                size: 16,
                color: AppColors.success,
              ),
              SizedBox(width: 4.w),
              Text('${revenue.trendPercent}%', style: label),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.thisMonth, style: label),
                    Text(money(revenue.thisMonth), style: amount),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(AppStrings.pendingBooking, style: label),
                  Text(
                    '${revenue.pendingBookings}',
                    style: amount?.copyWith(color: AppColors.secondary),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
