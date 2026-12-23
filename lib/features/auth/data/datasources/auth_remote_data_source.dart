import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

typedef LoginResponse = ({String token, UserModel user});

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._client);

  final ApiClient _client;

  /// Expects `{"data": {"token": "...", "user": {...}}}`.
  /// Adjust here if your API answers differently.
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final body = await _client.post(
      'auth/login',
      body: {'email': email, 'password': password},
    );

    if (body case {
      'data': {
        'token': final String token,
        'user': final Map<String, Object?> user,
      },
    }) {
      return (token: token, user: UserModel.fromJson(user));
    }
    throw const FormatException('Unexpected login response');
  }

  Future<void> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) => _client.post(
    'auth/register',
    body: {'name': name, 'phone': phone, 'email': email, 'password': password},
  );

  Future<void> verifyOtp({required String recipient, required String code}) =>
      _client.post(
        'auth/verify-otp',
        body: {'recipient': recipient, 'code': code},
      );

  Future<void> resendOtp(String recipient) =>
      _client.post('auth/resend-otp', body: {'recipient': recipient});

  Future<void> requestPasswordReset(String recipient) =>
      _client.post('auth/forgot-password', body: {'recipient': recipient});

  Future<void> resetPassword({
    required String recipient,
    required String code,
    required String password,
  }) => _client.post(
    'auth/reset-password',
    body: {'recipient': recipient, 'code': code, 'password': password},
  );
}
