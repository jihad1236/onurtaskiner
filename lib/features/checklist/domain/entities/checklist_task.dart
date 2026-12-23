class ChecklistTask {
  const ChecklistTask({
    required this.id,
    required this.title,
    required this.eventName,
    required this.dueAt,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String eventName;
  final DateTime dueAt;
  final bool isDone;
}
