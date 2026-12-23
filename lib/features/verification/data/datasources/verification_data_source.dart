import '../../domain/entities/verification_request.dart';

abstract interface class VerificationDataSource {
  Future<bool> fetchIsVerified();

  Future<void> submit(VerificationRequest request);

  Future<void> activate();
}
