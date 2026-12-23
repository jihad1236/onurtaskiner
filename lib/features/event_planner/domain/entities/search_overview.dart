import 'planned_event.dart';
import 'recent_search.dart';

class SearchOverview {
  const SearchOverview({
    required this.recentSearches,
    required this.recentlyViewed,
  });

  final List<RecentSearch> recentSearches;
  final List<PlannedEvent> recentlyViewed;
}
