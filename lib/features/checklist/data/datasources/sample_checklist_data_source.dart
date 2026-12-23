import '../../domain/entities/task_draft.dart';
import 'checklist_data_source.dart';

/// In-memory data until the API exists. Changes last for this run only.
class SampleChecklistDataSource implements ChecklistDataSource {
  SampleChecklistDataSource() {
    for (final title in _titles) {
      _add(title, 'The Grand Hall', DateTime(2027, 3, 20, 10));
    }
  }

  static const _titles = [
    'Venue booking',
    'Send Invitations',
    'Set Agenda',
    'Book Venue',
    'Finalize Guest List',
    'Arrange Catering',
    'Prepare Invitations',
  ];

  final List<Json> _tasks = [];
  int _lastId = 0;

  void _add(String title, String eventName, DateTime dueAt) => _tasks.add({
    'id': 'task-${++_lastId}',
    'title': title,
    'eventName': eventName,
    'dueAt': dueAt.toIso8601String(),
    'isDone': false,
  });

  @override
  Future<List<Json>> fetchTasks() async => [
    for (final task in _tasks) {...task},
  ];

  @override
  Future<void> addTasks(String eventName, List<TaskDraft> drafts) async {
    for (final draft in drafts) {
      _add(draft.title, eventName, draft.dueAt);
    }
  }

  @override
  Future<void> setDone(String taskId, {required bool isDone}) async {
    _tasks.firstWhere((task) => task['id'] == taskId)['isDone'] = isDone;
  }

  @override
  Future<void> deleteCompleted() async {
    _tasks.removeWhere((task) => task['isDone']! as bool);
  }
}
