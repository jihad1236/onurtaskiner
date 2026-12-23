import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../domain/entities/chat_thread.dart';

class ConversationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ConversationAppBar({
    required this.thread,
    required this.onBack,
    this.onOpenMembers,
    super.key,
  });

  /// `null` while loading.
  final ChatThread? thread;
  final VoidCallback onBack;
  final VoidCallback? onOpenMembers;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final thread = this.thread;

    return AppBar(
      toolbarHeight: preferredSize.height,
      backgroundColor: theme.colorScheme.surfaceContainerHighest,
      automaticallyImplyLeading: false,
      centerTitle: false,
      titleSpacing: 0,
      leading: CircleBackButton(onPressed: onBack),
      title: thread == null
          ? null
          : InkWell(
              onTap: onOpenMembers,
              child: Row(
                children: [
                  AppAvatar(image: thread.image, radius: 20.r),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          thread.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          thread.isOnline
                              ? AppStrings.online
                              : AppStrings.offline,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: thread.isOnline ? AppColors.success : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      actions: [
        if (onOpenMembers != null)
          IconButton(
            tooltip: AppStrings.viewMembers,
            onPressed: onOpenMembers,
            icon: const AppIcon(AppAssets.iconMoreVert),
          ),
      ],
    );
  }
}
