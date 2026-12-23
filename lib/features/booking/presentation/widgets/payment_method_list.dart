import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/payment_brand.dart';
import 'payment_method_tile.dart';

class PaymentMethodList extends StatefulWidget {
  const PaymentMethodList({
    required this.methods,
    required this.isPaying,
    required this.onPay,
    super.key,
  });

  final List<PaymentBrand> methods;
  final bool isPaying;
  final ValueChanged<PaymentBrand> onPay;

  @override
  State<PaymentMethodList> createState() => _PaymentMethodListState();
}

class _PaymentMethodListState extends State<PaymentMethodList> {
  late var _selected = widget.methods.first;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        for (final method in widget.methods)
          PaymentMethodTile(
            method: method,
            isSelected: method == _selected,
            onTap: () => setState(() => _selected = method),
          ),
        SizedBox(height: 24.h),
        AppButton(
          label: AppStrings.confirmAndPay,
          isLoading: widget.isPaying,
          onPressed: () => widget.onPay(_selected),
        ),
      ],
    );
  }
}
