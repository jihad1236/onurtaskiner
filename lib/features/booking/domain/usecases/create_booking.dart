import '../../../../core/utils/result.dart';
import '../entities/booking_details.dart';
import '../entities/booking_draft.dart';
import '../repositories/booking_repository.dart';

class CreateBooking {
  const CreateBooking(this._repository);

  final BookingRepository _repository;

  Future<Result<BookingDetails>> call(BookingDraft draft) =>
      _repository.createBooking(draft);
}
