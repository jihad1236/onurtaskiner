import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/payment_transaction.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.transaction, super.key});

  final PaymentTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;
    final small = theme.textTheme.labelSmall;

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: gold,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: const AppIcon(
              AppAssets.iconWalletCard,
              size: 28,
              color: AppColors.darkSurfaceVariant,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: theme.textTheme.labelLarge?.copyWith(color: gold),
                ),
                Text(transaction.source, style: small?.copyWith(color: gold)),
                Text(
                  '${AppStrings.transactionId} - ${transaction.id}',
                  style: small,
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                Formatters.currency(transaction.amount),
                style: theme.textTheme.labelLarge?.copyWith(color: gold),
              ),
              Text(Formatters.date(transaction.date), style: small),
              Text(
                Formatters.date(transaction.date, pattern: 'h:mm a'),
                style: small,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
