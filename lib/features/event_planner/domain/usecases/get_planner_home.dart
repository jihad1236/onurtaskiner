import '../../../../core/utils/result.dart';
import '../entities/planner_home.dart';
import '../repositories/event_planner_repository.dart';

class GetPlannerHome {
  const GetPlannerHome(this._repository);

  final EventPlannerRepository _repository;

  Future<Result<PlannerHome>> call() => _repository.getHome();
}
