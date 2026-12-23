import '../../../../core/utils/result.dart';
import '../repositories/event_planner_repository.dart';

class ClearRecentSearches {
  const ClearRecentSearches(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<void>> call() => _repository.clearRecentSearches();
}
