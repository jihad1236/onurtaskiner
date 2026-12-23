import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class VerifyOtp {
  const VerifyOtp(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String recipient,
    required String code,
  }) => _repository.verifyOtp(recipient: recipient, code: code);
}
