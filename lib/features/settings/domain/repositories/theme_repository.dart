import '../entities/accent_color.dart';

enum AppThemeMode { system, light, dark }

abstract interface class ThemeRepository {
  AppThemeMode load();

  Future<void> save(AppThemeMode mode);

  /// `null` until the user picks a colour.
  AccentColor? loadAccent();

  Future<void> saveAccent(AccentColor accent);
}
