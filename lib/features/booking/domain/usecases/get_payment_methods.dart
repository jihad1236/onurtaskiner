import '../../../../core/utils/result.dart';
import '../entities/payment_brand.dart';
import '../repositories/booking_repository.dart';

class GetPaymentMethods {
  const GetPaymentMethods(this._repository);

  final BookingRepository _repository;

  Future<Result<List<PaymentBrand>>> call() => _repository.getPaymentMethods();
}
