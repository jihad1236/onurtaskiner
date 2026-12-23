import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_team_data_source.dart';
import '../../data/repositories/team_repository_impl.dart';
import '../../domain/repositories/team_repository.dart';
import '../../domain/usecases/delete_shift.dart';
import '../../domain/usecases/delete_team_member.dart';
import '../../domain/usecases/get_shifts.dart';
import '../../domain/usecases/get_team_members.dart';
import '../../domain/usecases/save_shift.dart';
import '../../domain/usecases/save_team_member.dart';

final teamRepositoryProvider = Provider<TeamRepository>(
  (ref) => TeamRepositoryImpl(SampleTeamDataSource()),
);

final getTeamMembersProvider = Provider(
  (ref) => GetTeamMembers(ref.watch(teamRepositoryProvider)),
);

final saveTeamMemberProvider = Provider(
  (ref) => SaveTeamMember(ref.watch(teamRepositoryProvider)),
);

final deleteTeamMemberProvider = Provider(
  (ref) => DeleteTeamMember(ref.watch(teamRepositoryProvider)),
);

final getShiftsProvider = Provider(
  (ref) => GetShifts(ref.watch(teamRepositoryProvider)),
);

final saveShiftProvider = Provider(
  (ref) => SaveShift(ref.watch(teamRepositoryProvider)),
);

final deleteShiftProvider = Provider(
  (ref) => DeleteShift(ref.watch(teamRepositoryProvider)),
);
