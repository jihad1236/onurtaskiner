/// A task not saved yet.
class TaskDraft {
  const TaskDraft({required this.title, required this.dueAt});

  final String title;
  final DateTime dueAt;
}
