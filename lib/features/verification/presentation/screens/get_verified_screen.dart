import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';

class GetVerifiedScreen extends StatelessWidget {
  const GetVerifiedScreen({
    required this.onStart,
    required this.onLater,
    super.key,
  });

  final VoidCallback onStart;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.getVerified, onBack: onLater),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                AppIcon(
                  AppAssets.iconVerifiedSeal,
                  size: 140.r,
                  keepColors: true,
                ),
                SizedBox(height: 32.h),
                Text(
                  AppStrings.verifyHeadline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 32.h),
                AppButton(
                  label: AppStrings.getVerified,
                  height: 48,
                  onPressed: onStart,
                ),
                SizedBox(height: 16.h),
                AppButton(
                  label: AppStrings.maybeLater,
                  height: 48,
                  outlined: true,
                  onPressed: onLater,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
