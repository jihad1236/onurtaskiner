import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({required this.onGetStarted, super.key});

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.onboardingBackdrop, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.photoScrim),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    AppStrings.onboardingHeadline,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(height: 48.h),
                  AppButton(
                    label: AppStrings.getStarted,
                    backgroundColor: AppColors.secondary,
                    onPressed: onGetStarted,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
