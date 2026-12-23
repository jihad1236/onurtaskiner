import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../domain/entities/provider_booking.dart';
import '../providers/provider_booking_controller.dart';
import '../widgets/async_body.dart';
import '../widgets/provider_booking_details.dart';

/// One screen for the whole life of a booking: requested, accepted, confirmed.
class ProviderBookingScreen extends ConsumerWidget {
  const ProviderBookingScreen({
    required this.bookingId,
    required this.onBack,
    required this.onPay,
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;

  /// Takes the payment and completes with `true` when it went through.
  final Future<bool> Function() onPay;
  final Widget? bottomNavigationBar;

  Future<void> _pay(BuildContext context, WidgetRef ref) async {
    final controller = providerBookingProvider(bookingId);
    // Keeps the booking loaded while the payment screen covers this one.
    final subscription = ref.listenManual(controller, (_, _) {});
    try {
      if (!await onPay() || !context.mounted) return;

      final failure = await ref.read(controller.notifier).recordPayment();
      if (failure != null && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      }
    } finally {
      subscription.close();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(providerBookingProvider(bookingId));
    final status = booking.value?.status;
    final isConfirmed =
        status != null && status.index >= ProviderBookingStatus.confirmed.index;

    return Scaffold(
      appBar: AppPageBar(
        title: isConfirmed
            ? AppStrings.hireDetailsTitle
            : AppStrings.hireBookingTitle,
        onBack: onBack,
      ),
      bottomNavigationBar: bottomNavigationBar,
      body: AsyncBody(
        value: booking,
        onRetry: () => ref.invalidate(providerBookingProvider(bookingId)),
        builder: (value) => RefreshIndicator(
          onRefresh: () =>
              ref.refresh(providerBookingProvider(bookingId).future),
          child: ListView(
            padding: EdgeInsets.all(20.r),
            children: [
              ProviderBookingDetails(booking: value),
              SizedBox(height: 16.h),
              if (value.status == ProviderBookingStatus.requested) ...[
                Text(
                  AppStrings.hireAwaitingReply,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 8.h),
              ],
              AppButton(
                label: isConfirmed
                    ? AppStrings.hireNextPayment
                    : AppStrings.hireProceed,
                onPressed: value.canPay ? () => _pay(context, ref) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
