import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers/core_providers.dart';
import '../core/responsive/sizer.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/connectivity_listener.dart';
import '../features/settings/presentation/models/accent_color_ui.dart';
import '../features/settings/presentation/providers/theme_mode_provider.dart';
import 'accent_provider.dart';
import 'router/app_router.dart';
import 'router/app_routes.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);

    final accent = ref.watch(accentProvider).color;

    ref.listen(sessionExpiredProvider, (_, _) => router.go(AppRoutes.login));

    return Sizer(
      builder: (context, orientation, screenType) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: _messengerKey,
        routerConfig: router,
        themeMode: themeMode,
        theme: AppTheme.light(accent),
        darkTheme: AppTheme.dark(accent),
        builder: (context, child) => MediaQuery(
          // The design is fixed-scale, so system font scaling is ignored.
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.noScaling),
          child: ConnectivityListener(
            messengerKey: _messengerKey,
            child: child!,
          ),
        ),
      ),
    );
  }
}
