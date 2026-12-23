# flutter_tamplate

Flutter starter using Clean Architecture and Riverpod.

| Concern | Choice |
| --- | --- |
| State and dependency injection | flutter_riverpod |
| Navigation | go_router |
| HTTP | Dio |
| Storage | flutter_secure_storage (token), shared_preferences (settings) |
| Connectivity | connectivity_plus |

## Run

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=https://api.example.com/
```

## Check

```bash
flutter analyze
flutter test
```

## Flow

Splash, then the bottom navigation shell. The login screen is at `/login`; the app
goes there when the server rejects a session.

Login expects `POST auth/login` to return `{"data": {"token": "...", "user": {...}}}`.
Change `auth_remote_data_source.dart` and `user_model.dart` to match your API.

Architecture and coding rules: [AGENTS.md](AGENTS.md).
Parked Firebase and WebSocket snippets: [docs/reference/](docs/reference/).
