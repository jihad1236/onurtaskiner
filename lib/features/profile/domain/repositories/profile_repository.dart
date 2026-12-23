import '../../../../core/utils/result.dart';
import '../entities/payment_summary.dart';
import '../entities/user_profile.dart';

abstract interface class ProfileRepository {
  Future<Result<UserProfile>> getProfile();

  Future<Result<void>> saveProfile(UserProfile profile);

  Future<Result<PaymentSummary>> getPaymentSummary();
}
