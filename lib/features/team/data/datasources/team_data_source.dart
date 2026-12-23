import '../../domain/entities/shift.dart';
import '../../domain/entities/team_member.dart';

typedef Json = Map<String, Object?>;

abstract interface class TeamDataSource {
  Future<List<Json>> fetchMembers();

  Future<void> saveMember(TeamMember member);

  Future<void> deleteMember(String memberId);

  Future<List<Json>> fetchShifts();

  Future<void> saveShift(Shift shift);

  Future<void> deleteShift(String shiftId);
}
