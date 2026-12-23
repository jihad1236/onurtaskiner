import '../../domain/entities/venue_filter.dart';

typedef Json = Map<String, Object?>;

/// Raw planner data. Implement this over `ApiClient` when the API exists.
abstract interface class EventPlannerDataSource {
  /// Keys: `nextEvent`, `featured`, `upcoming`, `nearby`, `services`.
  Future<Json> fetchHome();

  /// Keys: `recentSearches`, `recentlyViewed`.
  Future<Json> fetchSearchOverview();

  Future<void> clearRecentSearches();

  /// Keys: `venue`, `reviews`.
  Future<Json> fetchVenueDetails(String venueId);

  /// Venues matching [filter].
  Future<List<Json>> fetchVenues(VenueFilter filter);

  /// Keys per item: `venue`, `pricing`, `catering`, `parking`,
  /// `availability`, `extraServices`.
  Future<List<Json>> fetchComparison(List<String> venueIds);
}
