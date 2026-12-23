import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/accent_color.dart';
import 'theme_mode_provider.dart';

/// The colour the user picked. `null` leaves the app on its default.
final chosenAccentProvider =
    NotifierProvider<ChosenAccentNotifier, AccentColor?>(
      ChosenAccentNotifier.new,
    );

class ChosenAccentNotifier extends Notifier<AccentColor?> {
  @override
  AccentColor? build() => ref.watch(themeRepositoryProvider).loadAccent();

  Future<void> choose(AccentColor accent) async {
    state = accent;
    await ref.read(themeRepositoryProvider).saveAccent(accent);
  }
}
