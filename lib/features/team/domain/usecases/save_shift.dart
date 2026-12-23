import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/shift.dart';
import '../repositories/team_repository.dart';

class SaveShift {
  const SaveShift(this._repository);

  final TeamRepository _repository;

  Future<Result<void>> call(Shift shift) async {
    final name = shift.name.trim();
    if (name.isEmpty || shift.dates.isEmpty) {
      return const Err(
        UnexpectedFailure('Add a shift name and at least one day.'),
      );
    }
    if (shift.durationMinutes == 0) {
      return const Err(
        UnexpectedFailure('The end time must differ from the start time.'),
      );
    }
    return _repository.saveShift(
      Shift(
        id: shift.id,
        venueId: shift.venueId,
        name: name,
        startMinute: shift.startMinute,
        endMinute: shift.endMinute,
        dates: shift.dates,
        memberIds: shift.memberIds,
      ),
    );
  }
}
