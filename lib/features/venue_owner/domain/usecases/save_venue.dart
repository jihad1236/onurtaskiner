import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/venue_draft.dart';
import '../repositories/venue_owner_repository.dart';

class SaveVenue {
  const SaveVenue(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<void>> call(VenueDraft draft) async {
    final name = draft.name.trim();
    final location = draft.location.trim();
    if (name.isEmpty || location.isEmpty || draft.guests <= 0) {
      return const Err(
        UnexpectedFailure('Add a name, location and number of guests.'),
      );
    }
    return _repository.saveVenue(
      VenueDraft(
        id: draft.id,
        name: name,
        location: location,
        guests: draft.guests,
        coverImage: draft.coverImage,
        planImage: draft.planImage,
        amenities: draft.amenities,
        decorations: draft.decorations,
      ),
    );
  }
}
