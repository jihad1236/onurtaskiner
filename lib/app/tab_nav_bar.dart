import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/shell/presentation/providers/shell_tab_provider.dart';
import '../features/shell/presentation/widgets/shell_nav_bar.dart';
import 'router/app_routes.dart';

/// The shell's bar for screens pushed above it: a tap returns to that tab.
class TabNavBar extends ConsumerWidget {
  const TabNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ShellNavBar(
      selected: ref.watch(shellTabProvider),
      onSelected: (tab) {
        ref.read(shellTabProvider.notifier).select(tab);
        context.go(AppRoutes.home);
      },
    );
  }
}
