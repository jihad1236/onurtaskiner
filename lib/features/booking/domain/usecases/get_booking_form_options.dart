import '../../../../core/utils/result.dart';
import '../entities/booking_form_options.dart';
import '../repositories/booking_repository.dart';

class GetBookingFormOptions {
  const GetBookingFormOptions(this._repository);

  final BookingRepository _repository;

  Future<Result<BookingFormOptions>> call(String venueId) =>
      _repository.getFormOptions(venueId);
}
