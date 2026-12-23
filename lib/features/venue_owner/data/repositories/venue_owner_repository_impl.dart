import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/owned_venue.dart';
import '../../domain/entities/owner_booking.dart';
import '../../domain/entities/owner_dashboard.dart';
import '../../domain/entities/venue_draft.dart';
import '../../domain/repositories/venue_owner_repository.dart';
import '../datasources/venue_owner_data_source.dart';
import '../models/owned_venue_model.dart';
import '../models/owner_booking_model.dart';
import '../models/owner_dashboard_model.dart';

class VenueOwnerRepositoryImpl implements VenueOwnerRepository {
  const VenueOwnerRepositoryImpl(this._source);

  final VenueOwnerDataSource _source;

  @override
  Future<Result<OwnerDashboard>> getDashboard() => guard(
    'Load overview',
    () async => OwnerDashboardModel.fromJson(await _source.fetchDashboard()),
  );

  @override
  Future<Result<List<OwnedVenue>>> getVenues() =>
      guard('Load venues', () async {
        final bookings = (await _source.fetchBookings()).map(
          OwnerBookingModel.fromJson,
        );
        // A date is taken once its booking has been accepted.
        final booked = <String, Set<DateTime>>{};
        for (final booking in bookings) {
          if (booking.status != OwnerBookingStatus.inProgress) continue;
          final date = booking.date;
          (booked[booking.venueId] ??= {}).add(
            DateTime(date.year, date.month, date.day),
          );
        }
        return [
          for (final json in await _source.fetchVenues())
            OwnedVenueModel.fromJson(
              json,
              bookedDates: booked[json['id']] ?? const {},
            ),
        ];
      });

  @override
  Future<Result<void>> saveVenue(VenueDraft draft) =>
      guard('Save venue', () => _source.saveVenue(draft));

  @override
  Future<Result<void>> setDatePrice(String venueId, DateTime date, int price) =>
      guard('Set price', () => _source.setDatePrice(venueId, date, price));

  @override
  Future<Result<List<OwnerBooking>>> getBookings() =>
      guard('Load bookings', () async {
        final items = await _source.fetchBookings();
        return items.map(OwnerBookingModel.fromJson).toList();
      });

  @override
  Future<Result<void>> setBookingPrice(String bookingId, int price) =>
      guard('Set price', () => _source.setBookingPrice(bookingId, price));

  @override
  Future<Result<void>> respond(String bookingId, {required bool accept}) =>
      guard('Answer booking', () => _source.respond(bookingId, accept: accept));

  @override
  Future<Result<void>> markPaymentDetailsAdded() =>
      guard('Add payment details', _source.markPaymentDetailsAdded);
}
