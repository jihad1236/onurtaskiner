import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_page_bar.dart';

/// Cover photo with the page title over it. [action] sits bottom right.
class VenueCoverHeader extends StatelessWidget {
  const VenueCoverHeader({
    required this.image,
    required this.title,
    required this.onBack,
    this.action,
    super.key,
  });

  final String image;
  final String title;
  final VoidCallback onBack;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;

    return Stack(
      children: [
        AppImage(image, width: double.infinity, height: 260.h),
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [Color(0x99000000), AppColors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          left: 12.w,
          right: 12.w,
          top: top + 8,
          child: Row(
            children: [
              CircleBackButton(onPressed: onBack),
              Expanded(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(color: AppColors.white),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ),
        if (action != null)
          Positioned(right: 12.w, bottom: 12.h, child: action!),
      ],
    );
  }
}
