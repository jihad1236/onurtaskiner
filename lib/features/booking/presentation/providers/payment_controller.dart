import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/payment_brand.dart';
import 'booking_providers.dart';
import 'booking_queries.dart';

/// Pays a deposit. The value turns `true` once it has gone through.
final paymentControllerProvider =
    AsyncNotifierProvider.autoDispose<PaymentController, bool>(
      PaymentController.new,
    );

class PaymentController extends AsyncNotifier<bool> {
  @override
  bool build() => false;

  Future<void> pay(String bookingId, PaymentBrand method) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(payDepositProvider)(bookingId, method);
    if (!ref.mounted) return;

    switch (result) {
      case Ok():
        ref
          ..invalidate(bookingsProvider)
          ..invalidate(bookingDetailsProvider(bookingId));
        state = const AsyncData(true);
      case Err(:final failure):
        state = AsyncError(failure, StackTrace.current);
    }
  }
}
