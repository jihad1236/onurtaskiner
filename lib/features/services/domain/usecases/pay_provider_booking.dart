import '../../../../core/utils/result.dart';
import '../entities/provider_booking.dart';
import '../repositories/services_repository.dart';

class PayProviderBooking {
  const PayProviderBooking(this._repository);

  final ServicesRepository _repository;

  Future<Result<ProviderBooking>> call(String bookingId) =>
      _repository.payBooking(bookingId);
}
