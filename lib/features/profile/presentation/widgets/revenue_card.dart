import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/payment_summary.dart';
import 'revenue_figure.dart';

class RevenueCard extends StatelessWidget {
  const RevenueCard({required this.summary, super.key});

  final PaymentSummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(20.r),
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
                child: RevenueFigure(
                  label: AppStrings.totalRevenue,
                  amount: summary.totalRevenue,
                  large: true,
                ),
              ),
              const AppIcon(
                AppAssets.iconTrendingUp,
                size: 20,
                color: AppColors.success,
              ),
              SizedBox(width: 4.w),
              Text(
                '${summary.trendPercent}%',
                style: textTheme.titleMedium?.copyWith(color: AppColors.white),
              ),
            ],
          ),
          SizedBox(height: 32.h),
          Row(
            children: [
              Expanded(
                child: RevenueFigure(
                  label: AppStrings.thisMonth,
                  amount: summary.thisMonth,
                ),
              ),
              Expanded(
                child: RevenueFigure(
                  label: AppStrings.withdrawableBalance,
                  amount: summary.withdrawable,
                  alignment: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
