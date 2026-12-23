import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/invitation_providers.dart';
import '../widgets/invitation_card.dart';
import '../widgets/invitation_share_dialog.dart';

class InvitationCardScreen extends ConsumerWidget {
  const InvitationCardScreen({
    required this.eventId,
    required this.onBack,
    required this.onEdit,
    this.bottomNavigationBar,
    super.key,
  });

  final String eventId;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(
        title: AppStrings.invitationCard,
        onBack: onBack,
        actions: [
          IconButton(
            onPressed: onEdit,
            tooltip: AppStrings.editInvitation,
            color: Theme.of(context).colorScheme.secondary,
            icon: const AppIcon(AppAssets.iconEdit),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(invitationProvider(eventId)),
        onRetry: () => ref.invalidate(invitationProvider(eventId)),
        builder: (invitation) => ListView(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          children: [
            InvitationCard(invitation: invitation),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: AppButton(
                label: AppStrings.shareInvitation,
                icon: Icons.share,
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => const InvitationShareDialog(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
