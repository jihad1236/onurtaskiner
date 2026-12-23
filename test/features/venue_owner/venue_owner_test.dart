import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/venue_owner/data/datasources/sample_venue_owner_data_source.dart';
import 'package:flutter_tamplate/features/venue_owner/data/repositories/venue_owner_repository_impl.dart';
import 'package:flutter_tamplate/features/venue_owner/domain/entities/owner_booking.dart';
import 'package:flutter_tamplate/features/venue_owner/domain/entities/venue_draft.dart';
import 'package:flutter_tamplate/features/venue_owner/presentation/providers/venue_owner_controllers.dart';
import 'package:flutter_tamplate/features/venue_owner/presentation/providers/venue_owner_providers.dart';
import 'package:flutter_test/flutter_test.dart';

const _draft = VenueDraft(
  name: ' The Grand Hall ',
  location: 'New York',
  guests: 300,
  amenities: {'Wifi'},
  decorations: {
    'Table Shape': {'Round'},
  },
);

void main() {
  final now = DateTime(2027, 3, 1);

  VenueOwnerRepositoryImpl repository() =>
      VenueOwnerRepositoryImpl(SampleVenueOwnerDataSource(now: () => now));

  ProviderContainer container() => ProviderContainer.test(
    overrides: [venueOwnerRepositoryProvider.overrideWithValue(repository())],
  );

  test('a new owner starts with nothing', () async {
    final source = repository();

    final venues = await source.getVenues();
    final bookings = await source.getBookings();

    expect((venues as Ok).value, isEmpty);
    expect((bookings as Ok).value, isEmpty);
  });

  test('the first venue is saved and brings booking requests', () async {
    final scope = container();
    // Riverpod pauses providers nothing listens to, so listen as a screen would.
    scope.listen(ownerDashboardProvider, (_, _) {});
    await scope.read(ownedVenuesProvider.future);

    final failure = await scope.read(ownedVenuesProvider.notifier).save(_draft);
    final venues = await scope.read(ownedVenuesProvider.future);
    final dashboard = await scope.read(ownerDashboardProvider.future);

    expect(failure, isNull);
    expect(venues.single.name, 'The Grand Hall');
    expect(venues.single.decorations['Table Shape'], {'Round'});
    expect(dashboard.revenue.pendingBookings, 2);
  });

  test('a venue without guests is refused', () async {
    final scope = container();
    await scope.read(ownedVenuesProvider.future);

    final failure = await scope
        .read(ownedVenuesProvider.notifier)
        .save(const VenueDraft(name: 'Hall', location: 'Here', guests: 0));

    expect(failure, isNotNull);
  });

  test('accepting needs a price, then books the date', () async {
    final scope = container();
    await scope.read(ownedVenuesProvider.future);
    await scope.read(ownedVenuesProvider.notifier).save(_draft);
    var bookings = await scope.read(ownerBookingsProvider.future);
    final unpriced = bookings.firstWhere((booking) => booking.price == null);
    final controller = scope.read(ownerBookingsProvider.notifier);

    expect(await controller.respond(unpriced, accept: true), isNotNull);
    expect(await controller.setPrice(unpriced.id, 0), isNotNull);
    expect(await controller.setPrice(unpriced.id, 5000), isNull);
    bookings = await scope.read(ownerBookingsProvider.future);
    final priced = bookings.firstWhere((booking) => booking.id == unpriced.id);
    expect(await controller.respond(priced, accept: true), isNull);

    bookings = await scope.read(ownerBookingsProvider.future);
    expect(
      bookings.firstWhere((booking) => booking.id == unpriced.id).status,
      OwnerBookingStatus.inProgress,
    );
    final venue = (await scope.read(ownedVenuesProvider.future)).single;
    expect(
      venue.bookedDates,
      contains(DateTime(priced.date.year, priced.date.month, priced.date.day)),
    );
  });
}
