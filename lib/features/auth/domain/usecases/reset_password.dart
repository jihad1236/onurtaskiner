import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class ResetPassword {
  const ResetPassword(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String recipient,
    required String code,
    required String password,
  }) => _repository.resetPassword(
    recipient: recipient,
    code: code,
    password: password,
  );
}
