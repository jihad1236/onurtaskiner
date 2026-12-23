import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/features/shell/presentation/models/shell_tab.dart';
import 'package:flutter_tamplate/features/shell/presentation/providers/shell_tab_provider.dart';
import 'package:flutter_tamplate/features/shell/presentation/screens/shell_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('starts on Home and switches tabs', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: ShellScreen(screenFor: (tab) => Text('${tab.name} screen')),
        ),
      ),
    );
    expect(container.read(shellTabProvider), ShellTab.home);

    await tester.tap(find.text(ShellTab.profile.label).last);
    await tester.pumpAndSettle();

    expect(container.read(shellTabProvider), ShellTab.profile);
  });
}
