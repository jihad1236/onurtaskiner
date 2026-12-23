import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';

class CountdownBox extends StatelessWidget {
  const CountdownBox({required this.value, required this.label, super.key});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 52.w,
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.secondaryLight,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: textTheme.titleLarge?.copyWith(color: AppColors.secondary),
          ),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(color: AppColors.secondary),
          ),
        ],
      ),
    );
  }
}
