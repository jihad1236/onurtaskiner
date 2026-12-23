import '../../../../core/utils/result.dart';
import '../entities/service_category.dart';
import '../repositories/services_repository.dart';

class GetServiceCategories {
  const GetServiceCategories(this._repository);

  final ServicesRepository _repository;

  Future<Result<List<ServiceCategory>>> call() => _repository.getCategories();
}
