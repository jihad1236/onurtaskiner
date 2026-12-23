import '../../../../core/utils/result.dart';
import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

class GetBookings {
  const GetBookings(this._repository);

  final BookingRepository _repository;

  Future<Result<List<Booking>>> call() => _repository.getBookings();
}
