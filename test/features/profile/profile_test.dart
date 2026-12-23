import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/profile/domain/entities/user_profile.dart';
import 'package:flutter_tamplate/features/profile/presentation/providers/edit_profile_controller.dart';
import 'package:flutter_tamplate/features/profile/presentation/providers/profile_providers.dart';
import 'package:flutter_tamplate/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:flutter_tamplate/features/profile/presentation/screens/payment_history_screen.dart';
import 'package:flutter_tamplate/features/profile/presentation/screens/profile_screen.dart';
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

  test('saving trims and stores the profile', () async {
    final container = ProviderContainer.test();
    container.listen(editProfileProvider, (_, _) {});

    final saved = await container
        .read(editProfileProvider.notifier)
        .save(
          const UserProfile(
            firstName: ' Adam ',
            lastName: 'John',
            email: 'adam@example.com',
            country: 'USA',
            city: 'New York',
          ),
        );

    expect(saved, isTrue);
    final profile = await container.read(userProfileProvider.future);
    expect(profile.fullName, 'Adam John');
  });

  testWidgets('profile menu', (tester) async {
    var dark = true;
    await show(
      tester,
      ProfileScreen(
        isDarkMode: dark,
        onDarkModeChanged: (value) => dark = value,
        onEditProfile: () {},
        onPaymentHistory: () {},
        onNotifications: () {},
        onSwitchRole: () {},
        onColour: () {},
        onLogout: () {},
      ),
    );
    await tester.tap(find.byType(Switch).first);
    expect(dark, isFalse);
    expect(find.text('Log out'), findsOneWidget);
  });

  testWidgets('edit profile validates the email', (tester) async {
    await show(tester, EditProfileScreen(onBack: () {}));

    await tester.enterText(find.byType(TextFormField).at(2), 'nope');
    await tester.tap(find.text('Save Changes'));
    await tester.pump();

    expect(find.text('Invalid email address.'), findsOneWidget);
  });

  testWidgets('payment history', (tester) async {
    await show(tester, PaymentHistoryScreen(onBack: () {}));
    expect(find.text(r'$1,500'), findsOneWidget);
  });
}
