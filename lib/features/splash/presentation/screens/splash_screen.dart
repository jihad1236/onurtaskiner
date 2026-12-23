import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/splash_provider.dart';
import '../widgets/brand_wordmark.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashProvider, (_, next) {
      if (next.hasValue) onFinished();
    });

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 195.h),
            Image.asset(AppAssets.logoMark, width: 226.w),
            SizedBox(height: 36.h),
            const BrandWordmark(),
          ],
        ),
      ),
    );
  }
}
