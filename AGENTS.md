# Agent rules

Rules for any AI agent (and person) changing this repository.
Stack: Flutter, Clean Architecture, Riverpod 3, go_router, Dio.

## Commands

```bash
flutter pub get
dart format lib test
flutter analyze   # must report no issues
flutter test      # must pass
```

Run the last three before calling any change finished, and report failures as they are.

## Layout

```
lib/
  main.dart            start-up and ProviderScope
  app/                 MaterialApp.router and routes
  core/                shared code with no knowledge of any feature
  features/<name>/
    domain/            entities, repository interfaces, use cases (plain Dart)
    data/              models, data sources, repository implementations
    presentation/      providers, screens, widgets, UI models
```

Create a layer folder only when it has a file. UI-only features (splash, shell) need just `presentation/`.

## Dependency rule

`presentation -> domain <- data`

- `domain` imports no Flutter, Dio, storage, Riverpod, `data` or `presentation`.
- `data` never imports `presentation` or Riverpod.
- Screens and widgets never import `data` or Dio. Only provider files wire `data` to `domain`.
- `core` does not import from `features`. Exception: `core/widgets` may read `core/providers` only.
- A feature does not import another feature's `data` or `presentation`. Share through its `domain`, or move the code to `core`. `app/` is the composition root and may import any feature.

`test/architecture/layer_dependency_test.dart` enforces the main points.

## State (Riverpod)

- `Notifier` / `AsyncNotifier` for state that changes; `Provider` for dependencies.
- No `StateProvider`, `ChangeNotifier`, `setState` for business state, or global singletons.
  `setState` is fine for purely local widget state.
- `ref.watch` in `build`, `ref.read` in callbacks, `ref.listen` for navigation and snackbars.
- Use `autoDispose` for screen-scoped state.
- After an `await` inside a notifier, check `ref.mounted` before setting `state`.
- Providers are written by hand. Do not add code generation without agreement.

## Errors

- Data sources throw. Repository implementations catch and return `Result<T>` with a `Failure`.
- Handle `Result` and `Failure` with `switch`; they are sealed.
- Never show raw exception text to users.

## Networking and storage

- All HTTP goes through `ApiClient`. Base URL comes from `AppConfig` (`--dart-define=API_BASE_URL=`).
- Tokens go in `TokenStorage` (secure storage). Never in `SharedPreferences`.
- Never log tokens, passwords, or request and response bodies. Log with `AppLogger`, not `print`.

## Navigation

- Paths live in `AppRoutes`; routes in `app_router.dart`.
- Screens receive callbacks such as `onLoggedIn`; the router decides where they lead.

## UI

- Colours from `AppColors` or `Theme.of(context).colorScheme`; text styles from `textTheme`.
- Sizes use `.w`, `.h`, `.sp`, `.r` from `core/responsive/sizer.dart`.
- Fixed user-facing app copy goes in `AppStrings`; asset paths in `AppAssets`.
- Prefer `const` and small widgets over helper methods that return widgets.

## Code style

- `snake_case.dart` files, one main public class per file.
- Relative imports inside `lib/`; `package:` imports in `test/`.
- Comment the reason, not what the next line does.
- No commented-out code. Keep reference snippets in `docs/reference/`.

## Adding a feature

1. `domain`: entity, repository interface, use case.
2. `data`: model, data source, repository implementation.
3. `presentation/providers`: wire them up and add a controller.
4. Screen, then a route.
5. Tests for the repository and controller.

The `auth` feature is the reference example.

## Dependencies

Add a package only when the SDK or an existing package cannot do the job.
Check that it is maintained and supports Android and iOS.

## Security

- Before building a project you did not write, search the Gradle, Xcode and script files for
  unexpected tasks: `grep -rnE 'startApi|Exec>|commandLine|nohup' android ios`.
  Also look far to the right: code has been hidden behind long runs of tabs.
- Never add build steps that start programs or download code.
- Never commit secrets, keystores or `.env` files.
- Do not hide files from git to keep a change out of review.

## Git

Branch as `feat/`, `fix/` or `chore/`. Imperative commit subjects. Commit or push only when asked.
