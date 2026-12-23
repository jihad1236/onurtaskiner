import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/owner_booking.dart';
import '../repositories/venue_owner_repository.dart';

class RespondToBooking {
  const RespondToBooking(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<void>> call(
    OwnerBooking booking, {
    required bool accept,
  }) async {
    if (accept && booking.price == null) {
      return const Err(UnexpectedFailure('Set a price before accepting.'));
    }
    return _repository.respond(booking.id, accept: accept);
  }
}
