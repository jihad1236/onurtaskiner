import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';

/// Playback needs an audio package, so the button only announces that.
class VoiceBubble extends StatelessWidget {
  const VoiceBubble({required this.length, super.key});

  final Duration length;

  @override
  Widget build(BuildContext context) {
    final seconds = (length.inSeconds % 60).toString().padLeft(2, '0');

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton.filled(
            tooltip: AppStrings.playVoice,
            onPressed: () => showComingSoon(context),
            icon: const Icon(Icons.play_arrow),
          ),
          SizedBox(width: 8.w),
          const Icon(Icons.graphic_eq, color: AppColors.lightTextSecondary),
          SizedBox(width: 8.w),
          Text(
            '${length.inMinutes}:$seconds',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.lightTextPrimary),
          ),
          SizedBox(width: 8.w),
        ],
      ),
    );
  }
}
