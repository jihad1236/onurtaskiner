import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_services_data_source.dart';
import '../../data/repositories/services_repository_impl.dart';
import '../../domain/repositories/services_repository.dart';
import '../../domain/usecases/get_provider_booking.dart';
import '../../domain/usecases/get_provider_profile.dart';
import '../../domain/usecases/get_service_categories.dart';
import '../../domain/usecases/get_service_providers.dart';
import '../../domain/usecases/pay_provider_booking.dart';
import '../../domain/usecases/send_booking_request.dart';
import '../../domain/usecases/submit_provider_review.dart';

final servicesRepositoryProvider = Provider<ServicesRepository>(
  (ref) => ServicesRepositoryImpl(SampleServicesDataSource()),
);

final getServiceCategoriesProvider = Provider(
  (ref) => GetServiceCategories(ref.watch(servicesRepositoryProvider)),
);

final getServiceProvidersProvider = Provider(
  (ref) => GetServiceProviders(ref.watch(servicesRepositoryProvider)),
);

final getProviderProfileProvider = Provider(
  (ref) => GetProviderProfile(ref.watch(servicesRepositoryProvider)),
);

final submitProviderReviewProvider = Provider(
  (ref) => SubmitProviderReview(ref.watch(servicesRepositoryProvider)),
);

final sendBookingRequestProvider = Provider(
  (ref) => SendBookingRequest(ref.watch(servicesRepositoryProvider)),
);

final getProviderBookingProvider = Provider(
  (ref) => GetProviderBooking(ref.watch(servicesRepositoryProvider)),
);

final payProviderBookingProvider = Provider(
  (ref) => PayProviderBooking(ref.watch(servicesRepositoryProvider)),
);
