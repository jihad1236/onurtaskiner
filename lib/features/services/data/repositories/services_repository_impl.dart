import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/booking_request.dart';
import '../../domain/entities/provider_booking.dart';
import '../../domain/entities/provider_profile.dart';
import '../../domain/entities/service_category.dart';
import '../../domain/entities/service_provider.dart';
import '../../domain/repositories/services_repository.dart';
import '../datasources/services_data_source.dart';
import '../models/provider_booking_model.dart';
import '../models/provider_profile_model.dart';
import '../models/service_category_model.dart';
import '../models/service_provider_model.dart';

class ServicesRepositoryImpl implements ServicesRepository {
  const ServicesRepositoryImpl(this._source);

  final ServicesDataSource _source;

  @override
  Future<Result<List<ServiceCategory>>> getCategories() =>
      guard('Load services', () async {
        final items = await _source.fetchCategories();
        return items.map(ServiceCategoryModel.fromJson).toList();
      });

  @override
  Future<Result<List<ServiceProvider>>> getProviders(String categoryId) =>
      guard('Load providers', () async {
        final items = await _source.fetchProviders(categoryId);
        return items.map(ServiceProviderModel.fromJson).toList();
      });

  @override
  Future<Result<ProviderProfile>> getProfile(String providerId) => guard(
    'Load provider',
    () async =>
        ProviderProfileModel.fromJson(await _source.fetchProfile(providerId)),
  );

  @override
  Future<Result<void>> addReview(
    String providerId, {
    required int rating,
    required String comment,
  }) => guard(
    'Add review',
    () => _source.addReview(providerId, rating: rating, comment: comment),
  );

  @override
  Future<Result<ProviderBooking>> sendRequest(BookingRequest request) => guard(
    'Send booking request',
    () async =>
        ProviderBookingModel.fromJson(await _source.sendRequest(request)),
  );

  @override
  Future<Result<ProviderBooking>> getBooking(String bookingId) => guard(
    'Load booking',
    () async =>
        ProviderBookingModel.fromJson(await _source.fetchBooking(bookingId)),
  );

  @override
  Future<Result<ProviderBooking>> payBooking(String bookingId) => guard(
    'Pay booking',
    () async =>
        ProviderBookingModel.fromJson(await _source.payBooking(bookingId)),
  );
}
