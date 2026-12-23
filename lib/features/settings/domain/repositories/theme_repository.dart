enum AppThemeMode { system, light, dark }

abstract interface class ThemeRepository {
  AppThemeMode load();

  Future<void> save(AppThemeMode mode);
}
