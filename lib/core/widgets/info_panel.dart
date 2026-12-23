import 'package:flutter/material.dart';

import '../responsive/sizer.dart';

/// A card of label and value rows, such as booking or price details.
class InfoPanel extends StatelessWidget {
  const InfoPanel({
    required this.rows,
    this.title,
    this.highlightValues = false,
    super.key,
  });

  final String? title;
  final List<(String, String)> rows;

  /// Draws the values in gold, as for decoration choices.
  final bool highlightValues;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Text(
              title!,
              style: theme.textTheme.labelLarge?.copyWith(color: gold),
            ),
          for (final (label, value) in rows)
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodyMedium),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      value,
                      textAlign: TextAlign.end,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 14.sp,
                        color: highlightValues ? gold : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
