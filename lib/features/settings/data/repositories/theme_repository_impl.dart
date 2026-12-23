import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/accent_color.dart';
import '../../domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  const ThemeRepositoryImpl(this._preferences);

  static const _key = 'theme_mode';
  static const _accentKey = 'accent_color';

  final SharedPreferences _preferences;

  @override
  AppThemeMode load() =>
      AppThemeMode.values.asNameMap()[_preferences.getString(_key)] ??
      AppThemeMode.system;

  @override
  Future<void> save(AppThemeMode mode) =>
      _preferences.setString(_key, mode.name);

  @override
  AccentColor? loadAccent() =>
      AccentColor.values.asNameMap()[_preferences.getString(_accentKey)];

  @override
  Future<void> saveAccent(AccentColor accent) =>
      _preferences.setString(_accentKey, accent.name);
}
