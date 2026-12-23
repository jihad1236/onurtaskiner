import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/checklist_task.dart';
import '../models/task_view.dart';
import 'tasks_controller.dart';

typedef TaskView = ({TaskFilter filter, TaskSort sort});

final taskViewProvider = NotifierProvider<TaskViewNotifier, TaskView>(
  TaskViewNotifier.new,
);

class TaskViewNotifier extends Notifier<TaskView> {
  @override
  TaskView build() => (filter: TaskFilter.all, sort: TaskSort.date);

  void filterBy(TaskFilter filter) =>
      state = (filter: filter, sort: state.sort);

  void sortBy(TaskSort sort) => state = (filter: state.filter, sort: sort);
}

/// The tasks as the chosen filter and order show them.
final visibleTasksProvider = Provider<List<ChecklistTask>>((ref) {
  final (:filter, :sort) = ref.watch(taskViewProvider);
  final tasks = ref.watch(tasksProvider).value ?? const <ChecklistTask>[];

  return [
    for (final task in tasks)
      if (switch (filter) {
        TaskFilter.all => true,
        TaskFilter.pending => !task.isDone,
        TaskFilter.done => task.isDone,
      })
        task,
  ]..sort(
    (a, b) => switch (sort) {
      TaskSort.date => a.dueAt.compareTo(b.dueAt),
      TaskSort.name => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
    },
  );
});
