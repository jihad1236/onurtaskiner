import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_details.dart';
import '../../domain/entities/booking_draft.dart';
import '../../domain/entities/booking_form_options.dart';
import '../../domain/entities/payment_brand.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_data_source.dart';
import '../models/booking_details_model.dart';
import '../models/booking_draft_model.dart';
import '../models/booking_form_options_model.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  const BookingRepositoryImpl(this._source);

  final BookingDataSource _source;

  @override
  Future<Result<List<Booking>>> getBookings() => guard(
    'Loading bookings',
    () async => [
      for (final json in await _source.fetchBookings())
        BookingModel.fromJson(json),
    ],
  );

  @override
  Future<Result<BookingFormOptions>> getFormOptions(String venueId) => guard(
    'Loading booking form',
    () async => BookingFormOptionsModel.fromJson(
      await _source.fetchFormOptions(venueId),
    ),
  );

  @override
  Future<Result<BookingDetails>> createBooking(BookingDraft draft) => guard(
    'Creating booking',
    () async => BookingDetailsModel.fromJson(
      await _source.createBooking(BookingDraftModel.toJson(draft)),
    ),
  );

  @override
  Future<Result<BookingDetails>> getDetails(String bookingId) => guard(
    'Loading booking',
    () async =>
        BookingDetailsModel.fromJson(await _source.fetchDetails(bookingId)),
  );

  @override
  Future<Result<List<PaymentBrand>>> getPaymentMethods() => guard(
    'Loading payment methods',
    () async => [
      for (final name in await _source.fetchPaymentMethods())
        PaymentBrand.values.byName(name),
    ],
  );

  @override
  Future<Result<void>> payDeposit(String bookingId, PaymentBrand method) =>
      guard('Payment', () => _source.payDeposit(bookingId, method.name));
}
