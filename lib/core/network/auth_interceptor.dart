import 'package:dio/dio.dart';

import '../storage/token_storage.dart';

/// Gets a new access token. Returns `null` when the session cannot be renewed.
typedef TokenRefresher = Future<String?> Function();

/// Attaches the bearer token and handles 401 responses.
///
/// On a 401 it refreshes once (if a [TokenRefresher] is given) and replays the
/// request. Otherwise it clears the token and reports the expired session.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokenStorage,
    required this.onSessionExpired,
    this.refreshToken,
  });

  static const _retriedKey = 'auth_retried';
  static const _publicPaths = {'auth/login', 'auth/register', 'auth/refresh'};

  final Dio dio;
  final TokenStorage tokenStorage;
  final void Function() onSessionExpired;
  final TokenRefresher? refreshToken;

  /// Shared by concurrent 401s so only one refresh runs.
  Future<String?>? _pendingRefresh;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await tokenStorage.read();
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isExpired =
        err.response?.statusCode == 401 &&
        !_publicPaths.any(options.path.contains);
    if (!isExpired) return handler.next(err);

    final canRetry = options.extra[_retriedKey] != true;
    final newToken = canRetry ? await _refresh() : null;

    if (newToken == null) {
      await tokenStorage.clear();
      onSessionExpired();
      return handler.next(err);
    }

    await tokenStorage.save(newToken);
    options.extra[_retriedKey] = true;
    // Multipart bodies can only be sent once.
    final data = options.data;
    if (data is FormData) options.data = data.clone();

    try {
      handler.resolve(await dio.fetch<Object?>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _refresh() async {
    final refresh = refreshToken;
    if (refresh == null) return null;

    try {
      return await (_pendingRefresh ??= refresh());
    } on Exception {
      return null;
    } finally {
      _pendingRefresh = null;
    }
  }
}
