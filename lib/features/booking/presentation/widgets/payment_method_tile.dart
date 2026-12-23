import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/payment_brand.dart';
import '../models/booking_ui.dart';

class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    required this.method,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final PaymentBrand method;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10.r),
        child: CheckboxListTile(
          value: isSelected,
          onChanged: (_) => onTap(),
          activeColor: theme.colorScheme.secondary,
          contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
          title: Row(
            children: [
              Image.asset(method.logo, height: 28.r),
              SizedBox(width: 14.w),
              Flexible(
                child: Text(method.label, style: theme.textTheme.bodyLarge),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
