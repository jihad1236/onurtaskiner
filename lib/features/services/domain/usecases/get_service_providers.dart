import '../../../../core/utils/result.dart';
import '../entities/service_provider.dart';
import '../repositories/services_repository.dart';

class GetServiceProviders {
  const GetServiceProviders(this._repository);

  final ServicesRepository _repository;

  Future<Result<List<ServiceProvider>>> call(String categoryId) =>
      _repository.getProviders(categoryId);
}
