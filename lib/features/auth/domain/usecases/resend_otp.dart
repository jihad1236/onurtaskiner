import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class ResendOtp {
  const ResendOtp(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(String recipient) =>
      _repository.resendOtp(recipient);
}
