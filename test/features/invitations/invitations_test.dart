import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/invitations/data/datasources/sample_invitation_data_source.dart';
import 'package:flutter_tamplate/features/invitations/data/repositories/invitation_repository_impl.dart';
import 'package:flutter_tamplate/features/invitations/domain/entities/invitation.dart';
import 'package:flutter_tamplate/features/invitations/presentation/providers/invitation_providers.dart';
import 'package:flutter_tamplate/features/invitations/presentation/providers/save_invitation_controller.dart';
import 'package:flutter_tamplate/features/invitations/presentation/screens/edit_invitation_screen.dart';
import 'package:flutter_tamplate/features/invitations/presentation/screens/guest_list_screen.dart';
import 'package:flutter_tamplate/features/invitations/presentation/screens/invitation_card_screen.dart';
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

  test('a saved invitation is read back', () async {
    final repository = InvitationRepositoryImpl(SampleInvitationDataSource());
    const edited = Invitation(eventId: 'a', subject: 'Party', message: 'Come');

    await repository.saveInvitation(edited);
    final read = (await repository.getInvitation('a') as Ok<Invitation>).value;

    expect(read.subject, 'Party');
  });

  test('saving through the controller refreshes the card', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(saveInvitationControllerProvider, (_, _) {});

    await container
        .read(saveInvitationControllerProvider.notifier)
        .save(
          const Invitation(eventId: 'a', subject: 'Party', message: 'Come'),
        );
    final invitation = await container.read(invitationProvider('a').future);

    expect(container.read(saveInvitationControllerProvider).value, isTrue);
    expect(invitation.subject, 'Party');
  });

  testWidgets('invitation card opens the QR dialog', (tester) async {
    await show(
      tester,
      InvitationCardScreen(eventId: 'a', onBack: () {}, onEdit: () {}),
    );
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Share Invitation'));
    await tester.pumpAndSettle();

    expect(find.text('Share'), findsOneWidget);
  });

  testWidgets('edit invitation', (tester) async {
    await show(
      tester,
      EditInvitationScreen(eventId: 'a', onBack: () {}, onSaved: () {}),
    );
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    expect(find.text('Save & Changed'), findsOneWidget);
  });

  testWidgets('guest list filters by answer', (tester) async {
    await show(tester, GuestListScreen(eventId: 'a', onBack: () {}));
    await tester.tap(find.text('Denied 1'));
    await tester.pumpAndSettle();

    expect(find.text('Alex Cary'), findsOneWidget);
  });
}
