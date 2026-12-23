import 'package:dio/dio.dart';

import '../logging/app_logger.dart';

/// The single HTTP entry point for data sources.
///
/// Methods return the decoded body and throw [DioException] on failure.
class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<Object?> get(String path, {Map<String, Object?>? query}) =>
      _send('GET', path, query: query);

  Future<Object?> post(String path, {Object? body}) =>
      _send('POST', path, body: body);

  Future<Object?> put(String path, {Object? body}) =>
      _send('PUT', path, body: body);

  Future<Object?> patch(String path, {Object? body}) =>
      _send('PATCH', path, body: body);

  Future<Object?> delete(String path, {Object? body}) =>
      _send('DELETE', path, body: body);

  Future<Object?> uploadFile(
    String path, {
    required String filePath,
    required String field,
  }) async {
    final body = FormData.fromMap({
      field: await MultipartFile.fromFile(
        filePath,
        contentType: _imageType(filePath),
      ),
    });
    return _send('PATCH', path, body: body);
  }

  Future<Object?> _send(
    String method,
    String path, {
    Object? body,
    Map<String, Object?>? query,
  }) async {
    AppLogger.debug('$method $path');
    final response = await _dio.request<Object?>(
      path,
      data: body,
      queryParameters: query,
      options: Options(method: method),
    );
    return response.data;
  }

  DioMediaType _imageType(String filePath) {
    final extension = filePath.split('.').last.toLowerCase();
    return switch (extension) {
      'jpg' || 'jpeg' => DioMediaType('image', 'jpeg'),
      'png' => DioMediaType('image', 'png'),
      'gif' => DioMediaType('image', 'gif'),
      _ => throw ArgumentError('Unsupported image format: .$extension'),
    };
  }
}
