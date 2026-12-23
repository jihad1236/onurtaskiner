import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/provider_booking.dart';
import 'services_providers.dart';

final providerBookingProvider = AsyncNotifierProvider.autoDispose
    .family<ProviderBookingController, ProviderBooking, String>(
      ProviderBookingController.new,
    );

class ProviderBookingController extends AsyncNotifier<ProviderBooking> {
  ProviderBookingController(this.bookingId);

  final String bookingId;

  @override
  Future<ProviderBooking> build() async =>
      (await ref.watch(getProviderBookingProvider)(bookingId)).orThrow;

  /// Call once the payment screen reports success. Returns why it failed.
  Future<Failure?> recordPayment() async {
    final result = await ref.read(payProviderBookingProvider)(bookingId);
    if (!ref.mounted) return null;

    switch (result) {
      case Ok(:final value):
        state = AsyncData(value);
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
