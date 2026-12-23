import '../../../../core/utils/result.dart';
import '../entities/payment_summary.dart';
import '../repositories/profile_repository.dart';

class GetPaymentSummary {
  const GetPaymentSummary(this._repository);

  final ProfileRepository _repository;

  Future<Result<PaymentSummary>> call() => _repository.getPaymentSummary();
}
