import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_strings.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/booking/presentation/screens/booking_list_screen.dart';
import '../features/chat/presentation/screens/chat_list_screen.dart';
import '../features/checklist/presentation/screens/checklist_screen.dart';
import '../features/event_planner/presentation/screens/planner_home_screen.dart';
import '../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/settings/presentation/providers/theme_mode_provider.dart';
import '../features/shell/presentation/models/shell_tab.dart';
import '../features/shell/presentation/screens/shell_screen.dart';
import 'router/app_routes.dart';

/// Fills the shell's tabs and connects them to navigation.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    await ref.read(logoutUseCaseProvider)();
    if (context.mounted) context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(savedProfileProvider);
    final location = profile?.location ?? '';

    return ShellScreen(
      screenFor: (tab) => switch (tab) {
        ShellTab.home => PlannerHomeScreen(
          userName: profile?.name ?? AppStrings.guestName,
          userLocation: location.isEmpty ? AppStrings.noLocation : location,
          onSearch: () => context.push(AppRoutes.search),
          onOpenVenue: (id) => context.push(AppRoutes.venue(id)),
          onFilter: () => context.push(AppRoutes.filter),
          onExploreVenues: () => context.push(AppRoutes.venues),
          onOpenServices: () => context.push(AppRoutes.services),
          onOpenServiceCategory: (id) => context.push(AppRoutes.providers(id)),
          onNotifications: () => context.push(AppRoutes.notifications),
        ),
        ShellTab.checklist => ChecklistScreen(
          onAddTask: () => context.push(AppRoutes.newChecklist),
        ),
        ShellTab.booking => BookingListScreen(
          // A booking starts from a venue, so send the planner to pick one.
          onAddBooking: () => context.push(AppRoutes.venues),
          onOpenBooking: (id) => context.push(AppRoutes.booking(id)),
        ),
        ShellTab.chat => ChatListScreen(
          onOpenThread: (id) => context.push(AppRoutes.chat(id)),
        ),
        ShellTab.profile => ProfileScreen(
          isDarkMode: Theme.of(context).brightness == Brightness.dark,
          onDarkModeChanged: (dark) => ref
              .read(themeModeProvider.notifier)
              .setMode(dark ? ThemeMode.dark : ThemeMode.light),
          onEditProfile: () => context.push(AppRoutes.editProfile),
          onPaymentHistory: () => context.push(AppRoutes.paymentHistory),
          onNotifications: () => context.push(AppRoutes.notifications),
          onSwitchRole: () => context.go(AppRoutes.roleSelection),
          onColour: () => context.push(AppRoutes.colour),
          onLogout: () => _logout(context, ref),
        ),
      },
    );
  }
}
