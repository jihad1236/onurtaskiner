import '../../domain/entities/checklist_task.dart';

/// JSON form of [ChecklistTask].
class ChecklistTaskModel extends ChecklistTask {
  const ChecklistTaskModel({
    required super.id,
    required super.title,
    required super.eventName,
    required super.dueAt,
    super.isDone,
  });

  factory ChecklistTaskModel.fromJson(Map<String, Object?> json) =>
      ChecklistTaskModel(
        id: json['id']! as String,
        title: json['title']! as String,
        eventName: json['eventName']! as String,
        dueAt: DateTime.parse(json['dueAt']! as String),
        isDone: json['isDone']! as bool,
      );
}
