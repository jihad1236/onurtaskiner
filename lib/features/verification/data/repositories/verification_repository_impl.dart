import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/verification_request.dart';
import '../../domain/repositories/verification_repository.dart';
import '../datasources/verification_data_source.dart';

class VerificationRepositoryImpl implements VerificationRepository {
  const VerificationRepositoryImpl(this._source);

  final VerificationDataSource _source;

  @override
  Future<Result<bool>> isVerified() =>
      guard('Load verification', _source.fetchIsVerified);

  @override
  Future<Result<void>> submit(VerificationRequest request) =>
      guard('Submit verification', () => _source.submit(request));

  @override
  Future<Result<void>> activate() =>
      guard('Activate verification', _source.activate);
}
