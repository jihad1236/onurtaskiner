import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/verification_request.dart';
import '../repositories/verification_repository.dart';

class SubmitVerification {
  const SubmitVerification(this._repository);

  final VerificationRepository _repository;

  Future<Result<void>> call(VerificationRequest request) async {
    if (request.fullName.trim().isEmpty ||
        request.nationalId.isEmpty ||
        request.businessCertificate.isEmpty) {
      return const Err(UnexpectedFailure('Add your name and both documents.'));
    }
    return _repository.submit(request);
  }
}
