import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/profile_providers.dart';
import '../widgets/revenue_card.dart';
import '../widgets/transaction_tile.dart';

class PaymentHistoryScreen extends ConsumerWidget {
  const PaymentHistoryScreen({
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.paymentHistory, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: ref
          .watch(paymentSummaryProvider)
          .when(
            data: (summary) => ListView(
              padding: EdgeInsets.all(20.r),
              children: [
                RevenueCard(summary: summary),
                SizedBox(height: 32.h),
                if (summary.transactions.isEmpty)
                  const Center(child: Text(AppStrings.noPayments)),
                for (final transaction in summary.transactions)
                  TransactionTile(transaction: transaction),
              ],
            ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(paymentSummaryProvider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}
