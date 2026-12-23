import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_bar.dart';

/// Photo behind the title of a provider list.
class ProvidersCover extends StatelessWidget {
  const ProvidersCover({required this.title, required this.onBack, super.key});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170.h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppAssets.providersCover,
            fit: BoxFit.cover,
            color: AppColors.black.withValues(alpha: 0.45),
            colorBlendMode: BlendMode.darken,
          ),
          SafeArea(
            bottom: false,
            child: Row(
              children: [
                SizedBox(
                  width: 64.w,
                  child: CircleBackButton(onPressed: onBack),
                ),
                Expanded(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: AppColors.white),
                  ),
                ),
                SizedBox(width: 64.w),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
