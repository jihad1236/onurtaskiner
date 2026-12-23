import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/outline_pill_button.dart';

/// Adding a card belongs to the payment provider's SDK, which is not in yet.
class NoPaymentMethod extends StatelessWidget {
  const NoPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: AppStrings.noPaymentMethod,
      message: AppStrings.noPaymentMethodHint,
      icon: AppAssets.iconDollar,
      action: OutlinePillButton(
        label: AppStrings.addPaymentMethod,
        onPressed: () => showComingSoon(context),
      ),
    );
  }
}
