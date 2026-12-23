import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/shift.dart';
import '../../domain/entities/team_member.dart';
import 'team_providers.dart';

final teamMembersProvider =
    AsyncNotifierProvider<TeamMembersController, List<TeamMember>>(
      TeamMembersController.new,
    );

final shiftsProvider = AsyncNotifierProvider<ShiftsController, List<Shift>>(
  ShiftsController.new,
);

/// Each change returns why it failed, or `null`.
class TeamMembersController extends AsyncNotifier<List<TeamMember>> {
  @override
  Future<List<TeamMember>> build() async =>
      (await ref.watch(getTeamMembersProvider)()).orThrow;

  Future<Failure?> save(TeamMember member) =>
      _apply(() => ref.read(saveTeamMemberProvider)(member));

  Future<Failure?> delete(String memberId) =>
      _apply(() => ref.read(deleteTeamMemberProvider)(memberId));

  Future<Failure?> _apply(Future<Result<void>> Function() change) async {
    final result = await change();
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        // Deleting a member also takes them off their shifts.
        ref.invalidate(shiftsProvider);
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}

class ShiftsController extends AsyncNotifier<List<Shift>> {
  @override
  Future<List<Shift>> build() async =>
      (await ref.watch(getShiftsProvider)()).orThrow;

  Future<Failure?> save(Shift shift) =>
      _apply(() => ref.read(saveShiftProvider)(shift));

  Future<Failure?> delete(String shiftId) =>
      _apply(() => ref.read(deleteShiftProvider)(shiftId));

  Future<Failure?> _apply(Future<Result<void>> Function() change) async {
    final result = await change();
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
