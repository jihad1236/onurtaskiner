import '../../domain/entities/venue_draft.dart';

typedef Json = Map<String, Object?>;

abstract interface class VenueOwnerDataSource {
  Future<Json> fetchDashboard();

  Future<List<Json>> fetchVenues();

  Future<void> saveVenue(VenueDraft draft);

  Future<void> setDatePrice(String venueId, DateTime date, int price);

  Future<List<Json>> fetchBookings();

  Future<void> setBookingPrice(String bookingId, int price);

  Future<void> respond(String bookingId, {required bool accept});

  Future<void> markPaymentDetailsAdded();
}
