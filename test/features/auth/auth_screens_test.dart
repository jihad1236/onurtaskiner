import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/error/failure.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_tamplate/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_tamplate/features/auth/presentation/screens/change_password_screen.dart';
import 'package:flutter_tamplate/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:flutter_tamplate/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_tamplate/features/auth/presentation/screens/otp_screen.dart';
import 'package:flutter_tamplate/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(repository)],
        child: Sizer(builder: (_, _, _) => MaterialApp(home: screen)),
      ),
    );
  }

  testWidgets('login and sign up lay out', (tester) async {
    await show(tester, LoginScreen(onLoggedIn: () {}));
    expect(find.text('Forgot password?'), findsOneWidget);

    await show(tester, SignUpScreen(onBack: () {}, onSignedUp: (_) {}));
    expect(find.text('Retype Password'), findsOneWidget);
  });

  testWidgets('a full code is verified', (tester) async {
    when(
      () => repository.verifyOtp(recipient: '0724123456', code: '123456'),
    ).thenAnswer((_) async => const Ok(null));
    String? verified;
    await show(
      tester,
      OtpScreen(recipient: '0724123456', onVerified: (code) => verified = code),
    );
    expect(find.textContaining('0724****'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump();

    expect(verified, '123456');
  });

  testWidgets('a failed reset request shows its message', (tester) async {
    when(
      () => repository.requestPasswordReset('a@b.com'),
    ).thenAnswer((_) async => const Err(ServerFailure('No such account.')));
    String? sentTo;
    await show(
      tester,
      ForgotPasswordScreen(onBack: () {}, onCodeSent: (to) => sentTo = to),
    );

    await tester.enterText(find.byType(TextFormField), 'a@b.com');
    await tester.pump();
    await tester.tap(find.text('Send'));
    await tester.pump();
    await tester.pump();

    expect(find.text('No such account.'), findsOneWidget);
    expect(sentTo, isNull);
  });

  testWidgets('passwords must match before changing', (tester) async {
    await show(
      tester,
      ChangePasswordScreen(
        recipient: 'a@b.com',
        code: '123456',
        onBack: () {},
        onChanged: () {},
      ),
    );

    await tester.enterText(find.byType(TextFormField).first, 'Secret1!');
    await tester.enterText(find.byType(TextFormField).last, 'Secret2!');
    await tester.pump();
    await tester.tap(find.text('Changed'));
    await tester.pump();

    expect(find.text('Passwords do not match.'), findsOneWidget);
    verifyZeroInteractions(repository);
  });
}
