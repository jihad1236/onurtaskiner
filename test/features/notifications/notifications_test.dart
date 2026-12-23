import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/notifications/presentation/providers/notifications_controller.dart';
import 'package:flutter_tamplate/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('marking all read clears every unread notification', () async {
    final container = ProviderContainer.test();
    container.listen(notificationsProvider, (_, _) {});
    final before = await container.read(notificationsProvider.future);
    expect(before.any((item) => !item.isRead), isTrue);

    await container.read(notificationsProvider.notifier).markRead();

    final after = await container.read(notificationsProvider.future);
    expect(after.every((item) => item.isRead), isTrue);
  });

  testWidgets('notification list', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: Sizer(
          builder: (_, _, _) =>
              MaterialApp(home: NotificationsScreen(onBack: () {})),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Now'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pump();
  });
}
