/// Build-time configuration.
///
/// Override with `flutter run --dart-define=API_BASE_URL=https://api.example.com/`.
abstract final class AppConfig {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://tamlate.com/',
  );

  static const connectTimeout = Duration(seconds: 30);
  static const receiveTimeout = Duration(seconds: 30);
}
