import '../../../../core/utils/result.dart';
import '../entities/venue_details.dart';
import '../repositories/event_planner_repository.dart';

class GetVenueDetails {
  const GetVenueDetails(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<VenueDetails>> call(String venueId) =>
      _repository.getVenueDetails(venueId);
}
