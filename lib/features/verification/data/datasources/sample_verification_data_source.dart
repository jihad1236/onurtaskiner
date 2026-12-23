import '../../domain/entities/verification_request.dart';
import 'verification_data_source.dart';

/// Stands in for the API until it exists. Documents are not uploaded or kept.
class SampleVerificationDataSource implements VerificationDataSource {
  bool _submitted = false;
  bool _verified = false;

  @override
  Future<bool> fetchIsVerified() async => _verified;

  @override
  Future<void> submit(VerificationRequest request) async => _submitted = true;

  @override
  Future<void> activate() async {
    if (!_submitted) throw StateError('Nothing was submitted');
    _verified = true;
  }
}
