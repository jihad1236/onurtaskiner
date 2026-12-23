import '../../../../core/utils/result.dart';
import '../entities/owner_dashboard.dart';
import '../repositories/venue_owner_repository.dart';

class GetOwnerDashboard {
  const GetOwnerDashboard(this._repository);

  final VenueOwnerRepository _repository;

  Future<Result<OwnerDashboard>> call() => _repository.getDashboard();
}
