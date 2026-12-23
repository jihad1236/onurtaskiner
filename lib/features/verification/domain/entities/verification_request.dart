/// What an owner sends to earn the trust badge. Images are file paths.
class VerificationRequest {
  const VerificationRequest({
    required this.fullName,
    required this.nationalId,
    required this.businessCertificate,
    this.bio = '',
  });

  final String fullName;
  final String nationalId;
  final String businessCertificate;
  final String bio;
}
