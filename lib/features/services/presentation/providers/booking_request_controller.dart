import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/booking_request.dart';
import '../../domain/entities/provider_booking.dart';
import 'services_providers.dart';

/// State of the request form: idle (`null`), sending, sent or failed.
final bookingRequestControllerProvider =
    AsyncNotifierProvider.autoDispose<
      BookingRequestController,
      ProviderBooking?
    >(BookingRequestController.new);

class BookingRequestController extends AsyncNotifier<ProviderBooking?> {
  @override
  ProviderBooking? build() => null;

  Future<void> send(BookingRequest request) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(sendBookingRequestProvider)(request);
    if (!ref.mounted) return;

    state = switch (result) {
      Ok(:final value) => AsyncData(value),
      Err(:final failure) => AsyncError(failure, StackTrace.current),
    };
  }
}
