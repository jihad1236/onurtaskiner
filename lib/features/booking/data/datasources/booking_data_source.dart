typedef Json = Map<String, Object?>;

abstract interface class BookingDataSource {
  Future<List<Json>> fetchBookings();

  Future<Json> fetchFormOptions(String venueId);

  Future<Json> createBooking(Json draft);

  Future<Json> fetchDetails(String bookingId);

  Future<List<String>> fetchPaymentMethods();

  Future<void> payDeposit(String bookingId, String method);
}
