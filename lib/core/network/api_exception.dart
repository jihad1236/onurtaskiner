import 'package:dio/dio.dart';

import '../error/failure.dart';

/// Turns transport errors into domain [Failure]s.
Failure failureFromDio(DioException error) => switch (error.type) {
  DioExceptionType.connectionTimeout ||
  DioExceptionType.sendTimeout ||
  DioExceptionType.receiveTimeout => const NetworkFailure(
    'Request timed out. Please try again.',
  ),
  DioExceptionType.connectionError => const NetworkFailure(),
  DioExceptionType.badResponse => _failureFromResponse(error.response),
  _ => const UnexpectedFailure(),
};

Failure _failureFromResponse(Response<Object?>? response) {
  final status = response?.statusCode;
  final message = _messageFrom(response?.data);

  return switch (status) {
    401 => UnauthorizedFailure(
      message ?? 'Session expired. Please log in again.',
    ),
    403 => const ServerFailure(
      'Access denied. You lack permission for this resource.',
      statusCode: 403,
    ),
    _ => ServerFailure(
      message ?? 'Server returned an error.',
      statusCode: status,
    ),
  };
}

/// Reads `errorSources[].message`, `message` or `detail` from an error body.
String? _messageFrom(Object? body) {
  if (body is! Map) return null;

  final sources = body['errorSources'];
  if (sources is List && sources.isNotEmpty) {
    return sources
        .whereType<Map<Object?, Object?>>()
        .map((source) => source['message'] ?? 'Unknown error')
        .join(', ');
  }

  final message = body['message'] ?? body['detail'];
  return message?.toString();
}
