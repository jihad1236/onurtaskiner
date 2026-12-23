import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';

class PaymentDetailsPrompt extends StatelessWidget {
  const PaymentDetailsPrompt({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Ink(
        padding: EdgeInsets.symmetric(vertical: 36.h, horizontal: 16.w),
        decoration: BoxDecoration(
          gradient: AppColors.premiumGradient,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            const Icon(Icons.add_box, color: AppColors.white, size: 40),
            SizedBox(height: 12.h),
            Text(
              AppStrings.addPaymentDetails,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
