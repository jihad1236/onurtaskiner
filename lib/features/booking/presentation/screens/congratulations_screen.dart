import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';

class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({
    required this.onViewDetails,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onViewDetails;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The artwork is drawn on black, so it only suits the dark theme.
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: const AppPageBar(title: AppStrings.congratulations),
      bottomNavigationBar: bottomNavigationBar,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              if (isDark) ...[
                Image.asset(
                  AppAssets.congratsConfetti,
                  height: 300.h,
                  // Lifts the black to the background colour.
                  color: theme.scaffoldBackgroundColor,
                  colorBlendMode: BlendMode.lighten,
                ),
                SizedBox(height: 24.h),
              ],
              Text(
                AppStrings.bookingCompleted,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              SizedBox(height: 32.h),
              AppButton(
                label: AppStrings.bookingDetails,
                onPressed: onViewDetails,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
