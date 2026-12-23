import '../../../../core/utils/result.dart';
import '../entities/payment_brand.dart';
import '../repositories/booking_repository.dart';

class PayDeposit {
  const PayDeposit(this._repository);

  final BookingRepository _repository;

  Future<Result<void>> call(String bookingId, PaymentBrand method) =>
      _repository.payDeposit(bookingId, method);
}
