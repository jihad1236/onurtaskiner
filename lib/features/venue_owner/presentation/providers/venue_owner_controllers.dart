import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/owned_venue.dart';
import '../../domain/entities/owner_booking.dart';
import '../../domain/entities/owner_dashboard.dart';
import '../../domain/entities/venue_draft.dart';
import 'venue_owner_providers.dart';

final ownedVenuesProvider =
    AsyncNotifierProvider<OwnedVenuesController, List<OwnedVenue>>(
      OwnedVenuesController.new,
    );

final ownerBookingsProvider =
    AsyncNotifierProvider<OwnerBookingsController, List<OwnerBooking>>(
      OwnerBookingsController.new,
    );

/// Read again after every change to venues or bookings.
final ownerDashboardProvider = FutureProvider<OwnerDashboard>((ref) async {
  ref.watch(ownedVenuesProvider);
  ref.watch(ownerBookingsProvider);
  return (await ref.watch(getOwnerDashboardProvider)()).orThrow;
});

/// Each change returns why it failed, or `null`.
class OwnedVenuesController extends AsyncNotifier<List<OwnedVenue>> {
  @override
  Future<List<OwnedVenue>> build() async =>
      (await ref.watch(getOwnedVenuesProvider)()).orThrow;

  Future<Failure?> save(VenueDraft draft) async {
    final result = await ref.read(saveVenueProvider)(draft);
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        // The first venue brings bookings with it, and a rename changes them.
        ref.invalidate(ownerBookingsProvider);
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }

  Future<Failure?> setDatePrice(
    String venueId,
    DateTime date,
    int price,
  ) async {
    final result = await ref.read(setDatePriceProvider)(venueId, date, price);
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}

class OwnerBookingsController extends AsyncNotifier<List<OwnerBooking>> {
  @override
  Future<List<OwnerBooking>> build() async =>
      (await ref.watch(getOwnerBookingsProvider)()).orThrow;

  Future<Failure?> setPrice(String bookingId, int price) =>
      _apply(() => ref.read(setBookingPriceProvider)(bookingId, price));

  Future<Failure?> respond(OwnerBooking booking, {required bool accept}) =>
      _apply(() => ref.read(respondToBookingProvider)(booking, accept: accept));

  Future<Failure?> _apply(Future<Result<void>> Function() change) async {
    final result = await change();
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        // Accepting a booking also takes its date in the venue calendar.
        ref.invalidate(ownedVenuesProvider);
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
