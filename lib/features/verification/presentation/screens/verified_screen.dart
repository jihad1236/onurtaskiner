import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';

class VerifiedScreen extends StatelessWidget {
  const VerifiedScreen({required this.onDone, super.key});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppStrings.congratulations),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                Image.asset(AppAssets.congratsCheck, height: 240.h),
                SizedBox(height: 24.h),
                Text(AppStrings.youAreVerified, style: textTheme.titleLarge),
                SizedBox(height: 12.h),
                Text(
                  AppStrings.verifiedMessage,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
                SizedBox(height: 32.h),
                AppButton(
                  label: AppStrings.backToOverview,
                  height: 48,
                  onPressed: onDone,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
