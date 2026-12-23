import '../../../../core/utils/result.dart';
import '../entities/shift.dart';
import '../entities/team_member.dart';

abstract interface class TeamRepository {
  Future<Result<List<TeamMember>>> getMembers();

  Future<Result<void>> saveMember(TeamMember member);

  Future<Result<void>> deleteMember(String memberId);

  Future<Result<List<Shift>>> getShifts();

  Future<Result<void>> saveShift(Shift shift);

  Future<Result<void>> deleteShift(String shiftId);
}
