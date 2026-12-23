import 'package:dio/dio.dart';

import '../error/failure.dart';
import '../logging/app_logger.dart';
import '../network/api_exception.dart';
import 'result.dart';

/// Runs a data source call and turns anything it throws into a [Failure].
Future<Result<T>> guard<T>(String action, Future<T> Function() request) async {
  try {
    return Ok(await request());
  } on DioException catch (error) {
    return Err(failureFromDio(error));
  } catch (error, stackTrace) {
    // Also covers TypeError from a malformed payload.
    AppLogger.error('$action failed', error, stackTrace);
    return const Err(UnexpectedFailure());
  }
}

extension ResultValue<T> on Result<T> {
  /// For `FutureProvider`s, which report failures by throwing them.
  T get orThrow => switch (this) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
