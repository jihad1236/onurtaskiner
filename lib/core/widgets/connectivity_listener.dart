import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/core_providers.dart';
import '../theme/app_colors.dart';

/// Shows a snackbar when the connection drops or comes back.
class ConnectivityListener extends ConsumerWidget {
  const ConnectivityListener({
    required this.messengerKey,
    required this.child,
    super.key,
  });

  final GlobalKey<ScaffoldMessengerState> messengerKey;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(isOnlineProvider, (previous, next) {
      final isOnline = next.value;
      if (isOnline == null) return;

      // Stay silent when the app simply starts online.
      final wasOnline = previous?.value ?? true;
      if (isOnline == wasOnline) return;

      messengerKey.currentState
        ?..hideCurrentSnackBar()
        ..showSnackBar(_snackBar(isOnline));
    });

    return child;
  }

  SnackBar _snackBar(bool isOnline) => SnackBar(
    behavior: SnackBarBehavior.floating,
    backgroundColor: isOnline ? AppColors.success : AppColors.error,
    content: Row(
      children: [
        Icon(
          isOnline ? Icons.wifi_rounded : Icons.wifi_off_rounded,
          color: AppColors.white,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            isOnline
                ? 'Connection restored. You are back online.'
                : 'No internet connection. Check your data or Wi-Fi.',
            style: const TextStyle(color: AppColors.white),
          ),
        ),
      ],
    ),
  );
}
