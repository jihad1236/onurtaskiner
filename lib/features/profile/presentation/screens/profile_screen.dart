import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/notification_preference_provider.dart';
import '../providers/profile_providers.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';

/// Account menu. Theme, role and session belong to other features, so the app
/// passes them in.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    required this.isDarkMode,
    required this.onDarkModeChanged,
    required this.onEditProfile,
    required this.onPaymentHistory,
    required this.onNotifications,
    required this.onSwitchRole,
    required this.onColour,
    required this.onLogout,
    this.onBack,
    super.key,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback onEditProfile;
  final VoidCallback onPaymentHistory;
  final VoidCallback onNotifications;
  final VoidCallback onSwitchRole;
  final VoidCallback onColour;
  final VoidCallback onLogout;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.profileTitle, onBack: onBack),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        children: [
          ref
              .watch(userProfileProvider)
              .when(
                data: (profile) => ProfileHeader(profile: profile),
                error: (error, _) => FailureView(
                  message: (error as Failure).message,
                  onRetry: () => ref.invalidate(userProfileProvider),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
          SizedBox(height: 24.h),
          ProfileMenuTile(
            icon: AppAssets.iconProfileEdit,
            label: AppStrings.editProfile,
            onTap: onEditProfile,
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileEye,
            label: AppStrings.darkMode,
            onTap: () => onDarkModeChanged(!isDarkMode),
            trailing: Switch(value: isDarkMode, onChanged: onDarkModeChanged),
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileLanguage,
            label: AppStrings.language,
            onTap: () => showComingSoon(context),
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileNotification,
            label: AppStrings.notificationTitle,
            onTap: onNotifications,
            trailing: Switch(
              value: ref.watch(notificationsEnabledProvider),
              onChanged: (enabled) => ref
                  .read(notificationsEnabledProvider.notifier)
                  .set(enabled: enabled),
            ),
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileCard,
            label: AppStrings.paymentHistory,
            onTap: onPaymentHistory,
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileSwitch,
            label: AppStrings.switchRole,
            onTap: onSwitchRole,
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileColour,
            label: AppStrings.colour,
            onTap: onColour,
          ),
          ProfileMenuTile(
            icon: AppAssets.iconProfileLogout,
            label: AppStrings.logOut,
            onTap: onLogout,
            highlighted: true,
          ),
        ],
      ),
    );
  }
}
