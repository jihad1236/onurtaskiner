import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/notifications_controller.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(
        title: AppStrings.notificationTitle,
        onBack: onBack,
        actions: [
          PopupMenuButton<void>(
            icon: const AppIcon(AppAssets.iconMoreVert),
            itemBuilder: (_) => [
              PopupMenuItem(
                onTap: ref.read(notificationsProvider.notifier).markRead,
                child: const Text(AppStrings.markAllRead),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigationBar,
      body: ref
          .watch(notificationsProvider)
          .when(
            data: (items) => items.isEmpty
                ? const EmptyState(
                    title: AppStrings.noNotifications,
                    icon: AppAssets.iconNotification,
                  )
                : ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => SizedBox(height: 6.h),
                    itemBuilder: (context, index) => NotificationTile(
                      notification: items[index],
                      onTap: () => ref
                          .read(notificationsProvider.notifier)
                          .markRead(items[index].id),
                    ),
                  ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(notificationsProvider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}
