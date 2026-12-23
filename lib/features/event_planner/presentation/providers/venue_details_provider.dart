import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/venue_details.dart';
import 'event_planner_providers.dart';

final venueDetailsProvider = FutureProvider.autoDispose
    .family<VenueDetails, String>((ref, venueId) async {
      return switch (await ref.watch(getVenueDetailsProvider)(venueId)) {
        Ok(:final value) => value,
        Err(:final failure) => throw failure,
      };
    });
