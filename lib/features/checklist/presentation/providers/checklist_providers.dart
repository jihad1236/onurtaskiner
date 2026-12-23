import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_checklist_data_source.dart';
import '../../data/repositories/checklist_repository_impl.dart';
import '../../domain/repositories/checklist_repository.dart';
import '../../domain/usecases/add_tasks.dart';
import '../../domain/usecases/delete_completed_tasks.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/set_task_done.dart';

final checklistRepositoryProvider = Provider<ChecklistRepository>(
  (ref) => ChecklistRepositoryImpl(SampleChecklistDataSource()),
);

final getTasksProvider = Provider(
  (ref) => GetTasks(ref.watch(checklistRepositoryProvider)),
);

final addTasksProvider = Provider(
  (ref) => AddTasks(ref.watch(checklistRepositoryProvider)),
);

final setTaskDoneProvider = Provider(
  (ref) => SetTaskDone(ref.watch(checklistRepositoryProvider)),
);

final deleteCompletedTasksProvider = Provider(
  (ref) => DeleteCompletedTasks(ref.watch(checklistRepositoryProvider)),
);
