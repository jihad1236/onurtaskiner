import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../repositories/venue_owner_repository.dart';

class SetDatePrice {
  const SetDatePrice(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<void>> call(String venueId, DateTime date, int price) async {
    if (price <= 0) {
      return const Err(UnexpectedFailure('Enter a price above zero.'));
    }
    return _repository.setDatePrice(venueId, date, price);
  }
}
