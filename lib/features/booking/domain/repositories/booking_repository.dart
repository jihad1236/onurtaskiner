import '../../../../core/utils/result.dart';
import '../entities/booking.dart';
import '../entities/booking_details.dart';
import '../entities/booking_draft.dart';
import '../entities/booking_form_options.dart';
import '../entities/payment_brand.dart';

abstract interface class BookingRepository {
  Future<Result<List<Booking>>> getBookings();

  Future<Result<BookingFormOptions>> getFormOptions(String venueId);

  Future<Result<BookingDetails>> createBooking(BookingDraft draft);

  Future<Result<BookingDetails>> getDetails(String bookingId);

  Future<Result<List<PaymentBrand>>> getPaymentMethods();

  Future<Result<void>> payDeposit(String bookingId, PaymentBrand method);
}
