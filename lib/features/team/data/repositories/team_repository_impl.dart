import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/shift.dart';
import '../../domain/entities/team_member.dart';
import '../../domain/repositories/team_repository.dart';
import '../datasources/team_data_source.dart';
import '../models/shift_model.dart';
import '../models/team_member_model.dart';

class TeamRepositoryImpl implements TeamRepository {
  const TeamRepositoryImpl(this._source);

  final TeamDataSource _source;

  @override
  Future<Result<List<TeamMember>>> getMembers() => guard('Load team', () async {
    final items = await _source.fetchMembers();
    return items.map(TeamMemberModel.fromJson).toList();
  });

  @override
  Future<Result<void>> saveMember(TeamMember member) =>
      guard('Save team member', () => _source.saveMember(member));

  @override
  Future<Result<void>> deleteMember(String memberId) =>
      guard('Delete team member', () => _source.deleteMember(memberId));

  @override
  Future<Result<List<Shift>>> getShifts() => guard('Load shifts', () async {
    final items = await _source.fetchShifts();
    return items.map(ShiftModel.fromJson).toList();
  });

  @override
  Future<Result<void>> saveShift(Shift shift) =>
      guard('Save shift', () => _source.saveShift(shift));

  @override
  Future<Result<void>> deleteShift(String shiftId) =>
      guard('Delete shift', () => _source.deleteShift(shiftId));
}
