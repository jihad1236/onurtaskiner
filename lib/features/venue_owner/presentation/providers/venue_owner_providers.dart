import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_venue_owner_data_source.dart';
import '../../data/repositories/venue_owner_repository_impl.dart';
import '../../domain/repositories/venue_owner_repository.dart';
import '../../domain/usecases/add_payment_details.dart';
import '../../domain/usecases/get_owned_venues.dart';
import '../../domain/usecases/get_owner_bookings.dart';
import '../../domain/usecases/get_owner_dashboard.dart';
import '../../domain/usecases/respond_to_booking.dart';
import '../../domain/usecases/save_venue.dart';
import '../../domain/usecases/set_booking_price.dart';
import '../../domain/usecases/set_date_price.dart';

final venueOwnerRepositoryProvider = Provider<VenueOwnerRepository>(
  (ref) => VenueOwnerRepositoryImpl(SampleVenueOwnerDataSource()),
);

final getOwnerDashboardProvider = Provider(
  (ref) => GetOwnerDashboard(ref.watch(venueOwnerRepositoryProvider)),
);

final getOwnedVenuesProvider = Provider(
  (ref) => GetOwnedVenues(ref.watch(venueOwnerRepositoryProvider)),
);

final saveVenueProvider = Provider(
  (ref) => SaveVenue(ref.watch(venueOwnerRepositoryProvider)),
);

final setDatePriceProvider = Provider(
  (ref) => SetDatePrice(ref.watch(venueOwnerRepositoryProvider)),
);

final getOwnerBookingsProvider = Provider(
  (ref) => GetOwnerBookings(ref.watch(venueOwnerRepositoryProvider)),
);

final setBookingPriceProvider = Provider(
  (ref) => SetBookingPrice(ref.watch(venueOwnerRepositoryProvider)),
);

final respondToBookingProvider = Provider(
  (ref) => RespondToBooking(ref.watch(venueOwnerRepositoryProvider)),
);

final addPaymentDetailsProvider = Provider(
  (ref) => AddPaymentDetails(ref.watch(venueOwnerRepositoryProvider)),
);
