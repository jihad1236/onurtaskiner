import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/features/team/domain/entities/shift.dart';
import 'package:flutter_tamplate/features/team/domain/entities/team_member.dart';
import 'package:flutter_tamplate/features/team/presentation/providers/team_controllers.dart';
import 'package:flutter_test/flutter_test.dart';

const _member = TeamMember(
  id: '',
  venueId: 'venue-1',
  firstName: ' Kathryn ',
  lastName: 'Murphy',
  email: 'kathryn@example.com',
  phone: '123456789',
  position: 'Operations Manager',
);

Shift _shift({Set<String> members = const {}, int end = 17 * 60}) => Shift(
  id: '',
  venueId: 'venue-1',
  name: 'Shift A',
  startMinute: 9 * 60,
  endMinute: end,
  dates: {DateTime(2027, 3, 20)},
  memberIds: members,
);

void main() {
  test('a shift past midnight still has a positive duration', () {
    expect(_shift(end: 60).durationMinutes, 16 * 60);
  });

  test('deleting a member takes them off their shifts', () async {
    final scope = ProviderContainer.test();
    await scope.read(teamMembersProvider.future);
    await scope.read(shiftsProvider.future);
    final members = scope.read(teamMembersProvider.notifier);

    expect(await members.save(_member), isNull);
    final saved = (await scope.read(teamMembersProvider.future)).single;
    expect(saved.firstName, 'Kathryn');

    final shifts = scope.read(shiftsProvider.notifier);
    expect(await shifts.save(_shift(members: {saved.id})), isNull);
    expect((await scope.read(shiftsProvider.future)).single.memberIds, {
      saved.id,
    });

    expect(await members.delete(saved.id), isNull);
    expect((await scope.read(shiftsProvider.future)).single.memberIds, isEmpty);
  });

  test('a shift needs different start and end times', () async {
    final scope = ProviderContainer.test();
    await scope.read(shiftsProvider.future);

    final failure = await scope
        .read(shiftsProvider.notifier)
        .save(_shift(end: 9 * 60));

    expect(failure, isNotNull);
  });
}
