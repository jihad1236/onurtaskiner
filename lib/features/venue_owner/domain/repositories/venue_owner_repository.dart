import '../../../../core/utils/result.dart';
import '../entities/owned_venue.dart';
import '../entities/owner_booking.dart';
import '../entities/owner_dashboard.dart';
import '../entities/venue_draft.dart';

abstract interface class VenueOwnerRepository {
  Future<Result<OwnerDashboard>> getDashboard();

  Future<Result<List<OwnedVenue>>> getVenues();

  Future<Result<void>> saveVenue(VenueDraft draft);

  Future<Result<void>> setDatePrice(String venueId, DateTime date, int price);

  Future<Result<List<OwnerBooking>>> getBookings();

  Future<Result<void>> setBookingPrice(String bookingId, int price);

  Future<Result<void>> respond(String bookingId, {required bool accept});

  /// Card details stay with the payment provider, so none are passed here.
  Future<Result<void>> markPaymentDetailsAdded();
}
