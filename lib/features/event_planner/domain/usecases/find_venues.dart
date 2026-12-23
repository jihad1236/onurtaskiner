import '../../../../core/utils/result.dart';
import '../entities/venue.dart';
import '../entities/venue_filter.dart';
import '../repositories/event_planner_repository.dart';

class FindVenues {
  const FindVenues(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<List<Venue>>> call(VenueFilter filter) =>
      _repository.findVenues(filter);
}
