import '../../../../core/utils/result.dart';
import '../entities/booking_request.dart';
import '../entities/provider_booking.dart';
import '../entities/provider_profile.dart';
import '../entities/service_category.dart';
import '../entities/service_provider.dart';

abstract interface class ServicesRepository {
  Future<Result<List<ServiceCategory>>> getCategories();

  Future<Result<List<ServiceProvider>>> getProviders(String categoryId);

  Future<Result<ProviderProfile>> getProfile(String providerId);

  Future<Result<void>> addReview(
    String providerId, {
    required int rating,
    required String comment,
  });

  Future<Result<ProviderBooking>> sendRequest(BookingRequest request);

  Future<Result<ProviderBooking>> getBooking(String bookingId);

  Future<Result<ProviderBooking>> payBooking(String bookingId);
}
