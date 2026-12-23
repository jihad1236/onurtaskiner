import '../../../../core/utils/result.dart';
import '../entities/verification_request.dart';

abstract interface class VerificationRepository {
  Future<Result<bool>> isVerified();

  Future<Result<void>> submit(VerificationRequest request);

  /// Grants the badge once the fee has been paid.
  Future<Result<void>> activate();
}
