import '../../../../core/utils/result.dart';
import '../repositories/verification_repository.dart';

class GetVerificationStatus {
  const GetVerificationStatus(this._repository);

  final VerificationRepository _repository;

  Future<Result<bool>> call() => _repository.isVerified();
}
