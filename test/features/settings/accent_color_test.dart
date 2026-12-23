import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/app/accent_provider.dart';
import 'package:flutter_tamplate/core/providers/core_providers.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/core/theme/app_colors.dart';
import 'package:flutter_tamplate/core/theme/app_theme.dart';
import 'package:flutter_tamplate/features/settings/domain/entities/accent_color.dart';
import 'package:flutter_tamplate/features/settings/presentation/providers/accent_color_provider.dart';
import 'package:flutter_tamplate/features/settings/presentation/screens/colour_picker_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> container({String? gender, String? accent}) async {
    SharedPreferences.setMockInitialValues({
      if (gender != null)
        'onboarding_profile': jsonEncode({
          'role': 'eventPlanner',
          'name': 'Sam',
          'gender': gender,
        }),
      'accent_color': ?accent,
    });
    final preferences = await SharedPreferences.getInstance();
    return ProviderContainer.test(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
  }

  test('women get pink by default, everyone else navy', () async {
    expect(
      (await container(gender: 'female')).read(accentProvider),
      AccentColor.pink,
    );
    expect(
      (await container(gender: 'male')).read(accentProvider),
      AccentColor.navy,
    );
    expect((await container()).read(accentProvider), AccentColor.navy);
  });

  test('a picked colour wins over the default and is saved', () async {
    final ref = await container(gender: 'female');

    await ref.read(chosenAccentProvider.notifier).choose(AccentColor.green);

    expect(ref.read(accentProvider), AccentColor.green);
    final preferences = ref.read(sharedPreferencesProvider);
    expect(preferences.getString('accent_color'), 'green');
  });

  testWidgets('navy keeps gold highlights, pink replaces them', (tester) async {
    late ThemeData navy;
    late ThemeData pink;

    // The text theme is sized by Sizer, so build inside it.
    await tester.pumpWidget(
      Sizer(
        builder: (_, _, _) {
          navy = AppTheme.light();
          pink = AppTheme.light(AppColors.pink);
          return const SizedBox();
        },
      ),
    );

    expect(navy.colorScheme.secondary, AppColors.secondary);
    expect(pink.colorScheme.secondary, AppColors.pink);
  });

  testWidgets('saving on the picker applies the choice', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final ref = await container();
    var done = false;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: ref,
        child: Sizer(
          builder: (_, _, _) => MaterialApp(
            home: ColourPickerScreen(
              current: AccentColor.navy,
              onDone: () => done = true,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel('Pink'));
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(ref.read(chosenAccentProvider), AccentColor.pink);
    expect(done, isTrue);
  });
}
