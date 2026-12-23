import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/checklist/domain/entities/task_draft.dart';
import 'package:flutter_tamplate/features/checklist/presentation/models/task_view.dart';
import 'package:flutter_tamplate/features/checklist/presentation/providers/task_view_provider.dart';
import 'package:flutter_tamplate/features/checklist/presentation/providers/tasks_controller.dart';
import 'package:flutter_tamplate/features/checklist/presentation/screens/checklist_screen.dart';
import 'package:flutter_tamplate/features/checklist/presentation/screens/new_checklist_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tasks can be added, ticked, filtered and deleted', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(tasksProvider, (_, _) {});
    final tasks = await container.read(tasksProvider.future);
    final controller = container.read(tasksProvider.notifier);

    await controller.add('Wedding', [
      TaskDraft(title: 'Book DJ', dueAt: DateTime(2027, 4, 1)),
    ]);
    expect(
      await container.read(tasksProvider.future),
      hasLength(tasks.length + 1),
    );

    await controller.setDone(tasks.first.id, isDone: true);
    await container.read(tasksProvider.future);
    container.read(taskViewProvider.notifier).filterBy(TaskFilter.done);
    expect(container.read(visibleTasksProvider).single.id, tasks.first.id);

    await controller.deleteCompleted();
    await container.read(tasksProvider.future);
    expect(container.read(visibleTasksProvider), isEmpty);
  });

  test('a task needs an event name', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(tasksProvider, (_, _) {});
    await container.read(tasksProvider.future);

    final failure = await container.read(tasksProvider.notifier).add('  ', [
      TaskDraft(title: 'Book DJ', dueAt: DateTime(2027, 4, 1)),
    ]);

    expect(failure, isNotNull);
  });

  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: Sizer(builder: (_, _, _) => MaterialApp(home: screen)),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('list ticks a task', (tester) async {
    await show(tester, ChecklistScreen(onAddTask: () {}));

    await tester.tap(find.text('Arrange Catering'));
    await tester.pumpAndSettle();

    expect(find.byType(PopupMenuButton<void>), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Add Task'), findsOneWidget);
  });

  testWidgets('new task form saves', (tester) async {
    var saved = false;
    await show(
      tester,
      NewChecklistScreen(onBack: () {}, onSaved: () => saved = true),
    );
    await tester.tap(find.text('Add Task'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Wedding');
    await tester.enterText(find.byType(TextFormField).last, 'Book DJ');
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -600),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(saved, isTrue);
  });
}
