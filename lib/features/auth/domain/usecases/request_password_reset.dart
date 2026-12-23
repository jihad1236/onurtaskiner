import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class RequestPasswordReset {
  const RequestPasswordReset(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(String recipient) =>
      _repository.requestPasswordReset(recipient.trim());
}
