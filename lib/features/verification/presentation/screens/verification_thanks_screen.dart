import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';

class VerificationThanksScreen extends StatelessWidget {
  const VerificationThanksScreen({required this.onContinue, super.key});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                Text(AppStrings.thankYou, style: textTheme.headlineSmall),
                SizedBox(height: 24.h),
                AppIcon(
                  AppAssets.iconVerifiedSeal,
                  size: 140.r,
                  keepColors: true,
                ),
                SizedBox(height: 24.h),
                Text(
                  AppStrings.verificationReceived,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge,
                ),
                SizedBox(height: 32.h),
                AppButton(
                  label: AppStrings.continueToPayment,
                  height: 48,
                  onPressed: onContinue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
