import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/planner_home.dart';
import 'event_planner_providers.dart';

/// Errors are always a `Failure`.
final plannerHomeProvider = FutureProvider.autoDispose<PlannerHome>((
  ref,
) async {
  return switch (await ref.watch(getPlannerHomeProvider)()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
});
