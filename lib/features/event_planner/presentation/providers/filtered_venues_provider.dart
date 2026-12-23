import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../domain/entities/venue.dart';
import 'event_planner_providers.dart';
import 'venue_filter_provider.dart';

final filteredVenuesProvider = FutureProvider.autoDispose<List<Venue>>(
  (ref) async => (await ref.watch(findVenuesProvider)(
    ref.watch(venueFilterProvider),
  )).orThrow,
);
