import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import 'app_icon.dart';

/// The design's header: a round back button and a centred title.
class AppPageBar extends StatelessWidget implements PreferredSizeWidget {
  const AppPageBar({required this.title, this.onBack, this.actions, super.key});

  final String title;

  /// `null` hides the back button, as on a tab's first screen.
  final VoidCallback? onBack;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      automaticallyImplyLeading: false,
      leading: onBack == null ? null : CircleBackButton(onPressed: onBack!),
      actions: actions,
    );
  }
}

/// Also used on its own, over cover photos.
class CircleBackButton extends StatelessWidget {
  const CircleBackButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: IconButton.filled(
        onPressed: onPressed,
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        style: IconButton.styleFrom(
          backgroundColor: scheme.surfaceContainerHighest,
          foregroundColor: scheme.onSurface,
        ),
        icon: const AppIcon(AppAssets.iconArrowBack, size: 20),
      ),
    );
  }
}
