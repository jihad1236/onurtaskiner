import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_booking_data_source.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/usecases/create_booking.dart';
import '../../domain/usecases/get_booking_details.dart';
import '../../domain/usecases/get_booking_form_options.dart';
import '../../domain/usecases/get_bookings.dart';
import '../../domain/usecases/get_payment_methods.dart';
import '../../domain/usecases/pay_deposit.dart';

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepositoryImpl(SampleBookingDataSource()),
);

final getBookingsProvider = Provider(
  (ref) => GetBookings(ref.watch(bookingRepositoryProvider)),
);

final getBookingFormOptionsProvider = Provider(
  (ref) => GetBookingFormOptions(ref.watch(bookingRepositoryProvider)),
);

final createBookingProvider = Provider(
  (ref) => CreateBooking(ref.watch(bookingRepositoryProvider)),
);

final getBookingDetailsProvider = Provider(
  (ref) => GetBookingDetails(ref.watch(bookingRepositoryProvider)),
);

final getPaymentMethodsProvider = Provider(
  (ref) => GetPaymentMethods(ref.watch(bookingRepositoryProvider)),
);

final payDepositProvider = Provider(
  (ref) => PayDeposit(ref.watch(bookingRepositoryProvider)),
);
