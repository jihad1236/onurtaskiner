import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/onboarding/domain/entities/onboarding_role.dart';
import '../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../features/shell/presentation/models/owner_tab.dart';
import '../features/shell/presentation/models/shell_tab.dart';
import '../features/shell/presentation/providers/owner_tab_provider.dart';
import '../features/shell/presentation/providers/shell_tab_provider.dart';
import '../features/shell/presentation/widgets/shell_nav_bar.dart';
import 'router/app_routes.dart';

/// The shell's bar for screens pushed above it: a tap returns to that tab.
class TabNavBar extends ConsumerWidget {
  const TabNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(savedProfileProvider)?.role;

    if (role == OnboardingRole.venueOwner) {
      return ShellNavBar<OwnerTab>(
        tabs: OwnerTab.values,
        selected: ref.watch(ownerTabProvider),
        onSelected: (tab) {
          ref.read(ownerTabProvider.notifier).select(tab);
          context.go(AppRoutes.home);
        },
      );
    }
    return ShellNavBar<ShellTab>(
      selected: ref.watch(shellTabProvider),
      onSelected: (tab) {
        ref.read(shellTabProvider.notifier).select(tab);
        context.go(AppRoutes.home);
      },
    );
  }
}
