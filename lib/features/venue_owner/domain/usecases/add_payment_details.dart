import '../../../../core/utils/result.dart';
import '../repositories/venue_owner_repository.dart';

class AddPaymentDetails {
  const AddPaymentDetails(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<void>> call() => _repository.markPaymentDetailsAdded();
}
