import '../../../../core/utils/result.dart';
import '../entities/owner_booking.dart';
import '../repositories/venue_owner_repository.dart';

class GetOwnerBookings {
  const GetOwnerBookings(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<List<OwnerBooking>>> call() => _repository.getBookings();
}
