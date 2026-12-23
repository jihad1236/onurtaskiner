import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_event_planner_data_source.dart';
import '../../data/repositories/event_planner_repository_impl.dart';
import '../../domain/repositories/event_planner_repository.dart';
import '../../domain/usecases/clear_recent_searches.dart';
import '../../domain/usecases/compare_venues.dart';
import '../../domain/usecases/find_venues.dart';
import '../../domain/usecases/get_planner_home.dart';
import '../../domain/usecases/get_search_overview.dart';
import '../../domain/usecases/get_venue_details.dart';

final eventPlannerRepositoryProvider = Provider<EventPlannerRepository>(
  (ref) => EventPlannerRepositoryImpl(SampleEventPlannerDataSource()),
);

final getPlannerHomeProvider = Provider(
  (ref) => GetPlannerHome(ref.watch(eventPlannerRepositoryProvider)),
);

final getSearchOverviewProvider = Provider(
  (ref) => GetSearchOverview(ref.watch(eventPlannerRepositoryProvider)),
);

final clearRecentSearchesProvider = Provider(
  (ref) => ClearRecentSearches(ref.watch(eventPlannerRepositoryProvider)),
);

final getVenueDetailsProvider = Provider(
  (ref) => GetVenueDetails(ref.watch(eventPlannerRepositoryProvider)),
);

final findVenuesProvider = Provider(
  (ref) => FindVenues(ref.watch(eventPlannerRepositoryProvider)),
);

final compareVenuesUseCaseProvider = Provider(
  (ref) => CompareVenues(ref.watch(eventPlannerRepositoryProvider)),
);
