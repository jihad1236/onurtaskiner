import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../repositories/venue_owner_repository.dart';

class SetBookingPrice {
  const SetBookingPrice(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<void>> call(String bookingId, int price) async {
    if (price <= 0) {
      return const Err(UnexpectedFailure('Enter a price above zero.'));
    }
    return _repository.setBookingPrice(bookingId, price);
  }
}
