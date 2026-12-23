import 'package:dio/dio.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/logging/app_logger.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._tokenStorage);

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;

  @override
  Future<Result<User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remote.login(email: email, password: password);
      await _tokenStorage.save(response.token);
      return Ok(response.user);
    } on DioException catch (error) {
      return Err(failureFromDio(error));
    } catch (error, stackTrace) {
      // Also covers TypeError from a malformed payload.
      AppLogger.error('Login failed', error, stackTrace);
      return const Err(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _tokenStorage.clear();
      return const Ok(null);
    } on Exception catch (error, stackTrace) {
      AppLogger.error('Logout failed', error, stackTrace);
      return const Err(CacheFailure());
    }
  }

  @override
  Future<Result<void>> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) => guard(
    'Sign up',
    () => _remote.signUp(
      name: name,
      phone: phone,
      email: email,
      password: password,
    ),
  );

  @override
  Future<Result<void>> verifyOtp({
    required String recipient,
    required String code,
  }) => guard(
    'Code check',
    () => _remote.verifyOtp(recipient: recipient, code: code),
  );

  @override
  Future<Result<void>> resendOtp(String recipient) =>
      guard('Code resend', () => _remote.resendOtp(recipient));

  @override
  Future<Result<void>> requestPasswordReset(String recipient) => guard(
    'Password reset request',
    () => _remote.requestPasswordReset(recipient),
  );

  @override
  Future<Result<void>> resetPassword({
    required String recipient,
    required String code,
    required String password,
  }) => guard(
    'Password reset',
    () => _remote.resetPassword(
      recipient: recipient,
      code: code,
      password: password,
    ),
  );
}
