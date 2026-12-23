import '../../../../core/utils/result.dart';
import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<Result<User>> login({required String email, required String password});

  Future<Result<void>> logout();

  /// Creates the account; the server then sends a code to confirm it.
  Future<Result<void>> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  });

  /// [recipient] is the email address or phone number the code went to.
  Future<Result<void>> verifyOtp({
    required String recipient,
    required String code,
  });

  Future<Result<void>> resendOtp(String recipient);

  Future<Result<void>> requestPasswordReset(String recipient);

  Future<Result<void>> resetPassword({
    required String recipient,
    required String code,
    required String password,
  });
}
