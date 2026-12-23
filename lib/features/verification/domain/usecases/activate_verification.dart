import '../../../../core/utils/result.dart';
import '../repositories/verification_repository.dart';

class ActivateVerification {
  const ActivateVerification(this._repository);

  final VerificationRepository _repository;

  Future<Result<void>> call() => _repository.activate();
}
