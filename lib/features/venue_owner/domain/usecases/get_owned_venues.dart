import '../../../../core/utils/result.dart';
import '../entities/owned_venue.dart';
import '../repositories/venue_owner_repository.dart';

class GetOwnedVenues {
  const GetOwnedVenues(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<List<OwnedVenue>>> call() => _repository.getVenues();
}
