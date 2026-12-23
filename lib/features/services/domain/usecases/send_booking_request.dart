import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/booking_request.dart';
import '../entities/provider_booking.dart';
import '../repositories/services_repository.dart';

class SendBookingRequest {
  const SendBookingRequest(this._repository);

  final ServicesRepository _repository;

  Future<Result<ProviderBooking>> call(BookingRequest request) async {
    if (!request.endsAt.isAfter(request.startsAt)) {
      return const Err(
        UnexpectedFailure('End time must be after the start time.'),
      );
    }
    return _repository.sendRequest(request);
  }
}
