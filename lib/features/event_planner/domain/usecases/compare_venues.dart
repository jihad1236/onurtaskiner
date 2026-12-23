import '../../../../core/utils/result.dart';
import '../entities/venue_comparison.dart';
import '../repositories/event_planner_repository.dart';

class CompareVenues {
  const CompareVenues(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<List<VenueComparison>>> call(List<String> venueIds) =>
      _repository.compareVenues(venueIds);
}
