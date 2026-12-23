import '../../../../core/utils/result.dart';
import '../entities/planner_home.dart';
import '../entities/search_overview.dart';
import '../entities/venue.dart';
import '../entities/venue_comparison.dart';
import '../entities/venue_details.dart';
import '../entities/venue_filter.dart';

abstract interface class EventPlannerRepository {
  Future<Result<PlannerHome>> getHome();

  Future<Result<SearchOverview>> getSearchOverview();

  Future<Result<void>> clearRecentSearches();

  Future<Result<VenueDetails>> getVenueDetails(String venueId);

  Future<Result<List<Venue>>> findVenues(VenueFilter filter);

  Future<Result<List<VenueComparison>>> compareVenues(List<String> venueIds);
}
