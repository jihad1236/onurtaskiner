import '../../../../core/utils/result.dart';
import '../entities/provider_profile.dart';
import '../repositories/services_repository.dart';

class GetProviderProfile {
  const GetProviderProfile(this._repository);

  final ServicesRepository _repository;

  Future<Result<ProviderProfile>> call(String providerId) =>
      _repository.getProfile(providerId);
}
