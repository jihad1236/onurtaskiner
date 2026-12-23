import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class SignUp {
  const SignUp(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) => _repository.signUp(
    name: name.trim(),
    phone: phone.trim(),
    email: email.trim(),
    password: password,
  );
}
