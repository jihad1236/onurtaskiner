import '../../../../core/utils/result.dart';
import '../entities/search_overview.dart';
import '../repositories/event_planner_repository.dart';

class GetSearchOverview {
  const GetSearchOverview(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<SearchOverview>> call() => _repository.getSearchOverview();
}
