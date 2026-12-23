import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/booking_queries.dart';
import '../providers/payment_controller.dart';
import '../widgets/no_payment_method.dart';
import '../widgets/payment_method_list.dart';

/// Picks a saved method and pays the deposit.
class PaymentScreen extends ConsumerWidget {
  const PaymentScreen({
    required this.bookingId,
    required this.onBack,
    required this.onPaid,
    this.bottomNavigationBar,
    super.key,
  });

  /// `null` only picks the method: the caller records its own payment.
  final String? bookingId;
  final VoidCallback onBack;
  final VoidCallback onPaid;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final payment = ref.watch(paymentControllerProvider);

    ref.listen(paymentControllerProvider, (_, next) {
      if (next.isLoading) return;
      if (next.error case final Failure failure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      } else if (next.value ?? false) {
        onPaid();
      }
    });

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.paymentOption, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(paymentMethodsProvider),
        onRetry: () => ref.invalidate(paymentMethodsProvider),
        builder: (methods) => methods.isEmpty
            ? const NoPaymentMethod()
            : PaymentMethodList(
                methods: methods,
                isPaying: payment.isLoading,
                onPay: (method) => switch (bookingId) {
                  null => onPaid(),
                  final id =>
                    ref
                        .read(paymentControllerProvider.notifier)
                        .pay(id, method),
                },
              ),
      ),
    );
  }
}
