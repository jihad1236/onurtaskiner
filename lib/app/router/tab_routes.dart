import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/chat/presentation/screens/conversation_screen.dart';
import '../../features/chat/presentation/screens/group_members_screen.dart';
import '../../features/checklist/presentation/screens/new_checklist_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/payment_history_screen.dart';
import '../../features/settings/presentation/screens/colour_picker_screen.dart';
import '../accent_provider.dart';
import '../tab_nav_bar.dart';
import 'app_routes.dart';
import 'back.dart';

/// Screens opened from the checklist, chat and profile tabs.
/// Paths are relative to [AppRoutes.home].
final tabRoutes = <RouteBase>[
  GoRoute(
    path: 'checklist/new',
    builder: (context, state) => NewChecklistScreen(
      onBack: context.back,
      onSaved: context.back,
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'chat/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;
      return ConversationScreen(
        threadId: id,
        onBack: context.back,
        onOpenMembers: () => context.push(AppRoutes.chatMembers(id)),
      );
    },
    routes: [
      GoRoute(
        path: 'members',
        builder: (context, state) => GroupMembersScreen(
          threadId: state.pathParameters['id']!,
          onBack: context.back,
          bottomNavigationBar: const TabNavBar(),
        ),
      ),
    ],
  ),
  GoRoute(
    path: 'profile/edit',
    builder: (context, state) => EditProfileScreen(
      onBack: context.back,
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'profile/payments',
    builder: (context, state) => PaymentHistoryScreen(
      onBack: context.back,
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'profile/colour',
    builder: (context, state) => Consumer(
      builder: (context, ref, _) => ColourPickerScreen(
        current: ref.watch(accentProvider),
        onDone: context.back,
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
  ),
];
