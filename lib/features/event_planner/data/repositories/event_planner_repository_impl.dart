import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/planner_home.dart';
import '../../domain/entities/search_overview.dart';
import '../../domain/entities/venue.dart';
import '../../domain/entities/venue_comparison.dart';
import '../../domain/entities/venue_details.dart';
import '../../domain/entities/venue_filter.dart';
import '../../domain/repositories/event_planner_repository.dart';
import '../datasources/event_planner_data_source.dart';
import '../models/event_service_model.dart';
import '../models/planned_event_model.dart';
import '../models/recent_search_model.dart';
import '../models/venue_comparison_model.dart';
import '../models/venue_model.dart';
import '../models/venue_review_model.dart';

class EventPlannerRepositoryImpl implements EventPlannerRepository {
  const EventPlannerRepositoryImpl(this._source);

  final EventPlannerDataSource _source;

  @override
  Future<Result<PlannerHome>> getHome() => _guard(() async {
    final json = await _source.fetchHome();
    final next = json['nextEvent'] as Json?;
    return PlannerHome(
      nextEvent: next == null ? null : PlannedEventModel.fromJson(next),
      featured: _list(json['featured'], VenueModel.fromJson),
      upcoming: _list(json['upcoming'], PlannedEventModel.fromJson),
      nearby: _list(json['nearby'], VenueModel.fromJson),
      services: _list(json['services'], EventServiceModel.fromJson),
    );
  });

  @override
  Future<Result<SearchOverview>> getSearchOverview() => _guard(() async {
    final json = await _source.fetchSearchOverview();
    return SearchOverview(
      recentSearches: _list(json['recentSearches'], RecentSearchModel.fromJson),
      recentlyViewed: _list(json['recentlyViewed'], PlannedEventModel.fromJson),
    );
  });

  @override
  Future<Result<void>> clearRecentSearches() =>
      _guard(_source.clearRecentSearches);

  @override
  Future<Result<VenueDetails>> getVenueDetails(String venueId) =>
      _guard(() async {
        final json = await _source.fetchVenueDetails(venueId);
        return VenueDetails(
          venue: VenueModel.fromJson(json['venue']! as Json),
          reviews: _list(json['reviews'], VenueReviewModel.fromJson),
        );
      });

  @override
  Future<Result<List<Venue>>> findVenues(VenueFilter filter) => _guard(
    () async => _list(await _source.fetchVenues(filter), VenueModel.fromJson),
  );

  @override
  Future<Result<List<VenueComparison>>> compareVenues(List<String> venueIds) =>
      _guard(
        () async => _list(
          await _source.fetchComparison(venueIds),
          VenueComparisonModel.fromJson,
        ),
      );

  List<T> _list<T>(Object? value, T Function(Json) fromJson) => [
    for (final item in value! as List<Object?>) fromJson(item! as Json),
  ];

  Future<Result<T>> _guard<T>(Future<T> Function() request) =>
      guard('Planner request', request);
}
