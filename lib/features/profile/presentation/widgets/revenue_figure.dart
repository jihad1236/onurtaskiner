import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';

class RevenueFigure extends StatelessWidget {
  const RevenueFigure({
    required this.label,
    required this.amount,
    this.large = false,
    this.alignment = CrossAxisAlignment.start,
    super.key,
  });

  final String label;
  final double amount;
  final bool large;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final value = NumberFormat.currency(
      locale: 'en_US',
      symbol: r'$',
      decimalDigits: 0,
    ).format(amount);

    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          label,
          style: textTheme.titleSmall?.copyWith(color: AppColors.primaryLight),
        ),
        Text(
          value,
          style: (large ? textTheme.headlineMedium : textTheme.titleLarge)
              ?.copyWith(color: AppColors.white),
        ),
      ],
    );
  }
}
