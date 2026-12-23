import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/venue_filter.dart';

/// The filter last applied on the filter screen.
final venueFilterProvider = NotifierProvider<VenueFilterNotifier, VenueFilter>(
  VenueFilterNotifier.new,
);

class VenueFilterNotifier extends Notifier<VenueFilter> {
  @override
  VenueFilter build() => const VenueFilter();

  void apply(VenueFilter filter) => state = filter;

  void reset() => state = const VenueFilter();
}
