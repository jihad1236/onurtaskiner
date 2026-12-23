import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../domain/entities/venue_comparison.dart';
import 'event_planner_providers.dart';

/// Venue ids chosen for comparison. Kept for this run only.
final compareSelectionProvider =
    NotifierProvider<CompareSelectionNotifier, List<String>>(
      CompareSelectionNotifier.new,
    );

class CompareSelectionNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => const [];

  void add(String venueId) {
    if (!state.contains(venueId)) state = [...state, venueId];
  }

  void remove(String venueId) => state = [
    for (final id in state)
      if (id != venueId) id,
  ];

  void toggle(String venueId) =>
      state.contains(venueId) ? remove(venueId) : add(venueId);
}

final comparedVenuesProvider =
    FutureProvider.autoDispose<List<VenueComparison>>(
      (ref) async => (await ref.watch(compareVenuesUseCaseProvider)(
        ref.watch(compareSelectionProvider),
      )).orThrow,
    );
