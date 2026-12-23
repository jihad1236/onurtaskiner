import '../../domain/entities/shift.dart';
import '../../domain/entities/team_member.dart';
import 'team_data_source.dart';

/// In-memory data until the API exists. Changes last for this run only.
class SampleTeamDataSource implements TeamDataSource {
  final List<Json> _members = [];
  final List<Json> _shifts = [];
  int _lastId = 0;

  void _save(List<Json> items, String id, String prefix, Json fields) {
    if (id.isEmpty) {
      items.add({'id': '$prefix-${++_lastId}', ...fields});
    } else {
      items.firstWhere((item) => item['id'] == id).addAll(fields);
    }
  }

  @override
  Future<List<Json>> fetchMembers() async => [
    for (final member in _members) {...member},
  ];

  @override
  Future<void> saveMember(TeamMember member) async =>
      _save(_members, member.id, 'member', {
        'venueId': member.venueId,
        'firstName': member.firstName,
        'lastName': member.lastName,
        'email': member.email,
        'phone': member.phone,
        'position': member.position,
      });

  @override
  Future<void> deleteMember(String memberId) async {
    _members.removeWhere((member) => member['id'] == memberId);
    for (final shift in _shifts) {
      (shift['memberIds']! as List<String>).remove(memberId);
    }
  }

  @override
  Future<List<Json>> fetchShifts() async => [
    for (final shift in _shifts)
      {
        ...shift,
        'memberIds': [...shift['memberIds']! as List<String>],
      },
  ];

  @override
  Future<void> saveShift(Shift shift) async =>
      _save(_shifts, shift.id, 'shift', {
        'venueId': shift.venueId,
        'name': shift.name,
        'startMinute': shift.startMinute,
        'endMinute': shift.endMinute,
        'dates': [for (final date in shift.dates) date.toIso8601String()],
        'memberIds': <String>[...shift.memberIds],
      });

  @override
  Future<void> deleteShift(String shiftId) async =>
      _shifts.removeWhere((shift) => shift['id'] == shiftId);
}
