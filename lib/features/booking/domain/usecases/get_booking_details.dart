import '../../../../core/utils/result.dart';
import '../entities/booking_details.dart';
import '../repositories/booking_repository.dart';

class GetBookingDetails {
  const GetBookingDetails(this._repository);

  final BookingRepository _repository;

  Future<Result<BookingDetails>> call(String bookingId) =>
      _repository.getDetails(bookingId);
}
