import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';

class TextBubble extends StatelessWidget {
  const TextBubble({
    required this.text,
    required this.sentAt,
    required this.isMine,
    super.key,
  });

  final String text;
  final DateTime sentAt;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final corner = Radius.circular(8.r);

    return Container(
      constraints: BoxConstraints(maxWidth: 260.w),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.only(
          topLeft: isMine ? corner : Radius.zero,
          topRight: corner,
          bottomLeft: corner,
          bottomRight: isMine ? Radius.zero : corner,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: textTheme.bodyLarge?.copyWith(color: AppColors.white),
          ),
          SizedBox(height: 4.h),
          Text(
            Formatters.date(sentAt, pattern: 'HH:mm'),
            style: textTheme.labelSmall?.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
