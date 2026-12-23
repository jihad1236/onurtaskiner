import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_details.dart';
import '../../domain/entities/booking_form_options.dart';
import '../../domain/entities/payment_brand.dart';
import 'booking_providers.dart';

final bookingsProvider = FutureProvider.autoDispose<List<Booking>>(
  (ref) async => (await ref.watch(getBookingsProvider)()).orThrow,
);

final bookingFormOptionsProvider = FutureProvider.autoDispose
    .family<BookingFormOptions, String>(
      (ref, venueId) async =>
          (await ref.watch(getBookingFormOptionsProvider)(venueId)).orThrow,
    );

final bookingDetailsProvider = FutureProvider.autoDispose
    .family<BookingDetails, String>(
      (ref, bookingId) async =>
          (await ref.watch(getBookingDetailsProvider)(bookingId)).orThrow,
    );

final paymentMethodsProvider = FutureProvider.autoDispose<List<PaymentBrand>>(
  (ref) async => (await ref.watch(getPaymentMethodsProvider)()).orThrow,
);
