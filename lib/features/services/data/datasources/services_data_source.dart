import '../../domain/entities/booking_request.dart';

typedef Json = Map<String, Object?>;

abstract interface class ServicesDataSource {
  Future<List<Json>> fetchCategories();

  Future<List<Json>> fetchProviders(String categoryId);

  Future<Json> fetchProfile(String providerId);

  Future<void> addReview(
    String providerId, {
    required int rating,
    required String comment,
  });

  Future<Json> sendRequest(BookingRequest request);

  Future<Json> fetchBooking(String bookingId);

  Future<Json> payBooking(String bookingId);
}
