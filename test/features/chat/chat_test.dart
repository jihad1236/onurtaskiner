import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_tamplate/features/chat/presentation/providers/chat_providers.dart';
import 'package:flutter_tamplate/features/chat/presentation/providers/conversation_controller.dart';
import 'package:flutter_tamplate/features/chat/presentation/providers/group_members_controller.dart';
import 'package:flutter_tamplate/features/chat/presentation/screens/chat_list_screen.dart';
import 'package:flutter_tamplate/features/chat/presentation/screens/conversation_screen.dart';
import 'package:flutter_tamplate/features/chat/presentation/screens/group_members_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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

  test('sending adds a message and ignores blank text', () async {
    final container = ProviderContainer.test();
    final provider = conversationProvider('floyd');
    container.listen(provider, (_, _) {});
    await container.read(provider.future);

    await container.read(provider.notifier).send('   ');
    await container.read(provider.notifier).send(' Hi ');

    final messages = container.read(provider).value!.messages;
    expect((messages.single.content as TextContent).text, 'Hi');
    final threads = await container.read(chatThreadsProvider.future);
    expect(threads.first.id, 'floyd');
  });

  test('removing a member shortens the group', () async {
    final container = ProviderContainer.test();
    final provider = groupMembersProvider('birthday-group');
    container.listen(provider, (_, _) {});
    final before = await container.read(provider.future);

    await container.read(provider.notifier).remove(before.first.id);

    expect(container.read(provider).value, hasLength(before.length - 1));
  });

  testWidgets('chat list', (tester) async {
    await show(tester, ChatListScreen(onOpenThread: (_) {}));
    expect(find.text('Floyd Miles'), findsOneWidget);
  });

  testWidgets('conversation sends from the composer', (tester) async {
    await show(
      tester,
      ConversationScreen(
        threadId: 'samantha',
        onBack: () {},
        onOpenMembers: () {},
      ),
    );

    await tester.enterText(find.byType(TextField), 'See you there');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();

    expect(find.text('See you there'), findsOneWidget);
  });

  testWidgets('empty group conversation and members', (tester) async {
    await show(
      tester,
      ConversationScreen(
        threadId: 'birthday-group',
        onBack: () {},
        onOpenMembers: () {},
      ),
    );
    expect(find.text('Say hello'), findsOneWidget);

    await show(
      tester,
      GroupMembersScreen(threadId: 'birthday-group', onBack: () {}),
    );
    expect(find.text('44 Members'), findsOneWidget);
  });
}
