import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';

class ComparisonCell extends StatelessWidget {
  const ComparisonCell(this.text, {this.isHeading = false, super.key});

  final String text;

  /// Gold, as for row labels and venue names.
  final bool isHeading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Text(
        text,
        style: isHeading
            ? theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.secondary,
              )
            : theme.textTheme.bodyLarge?.copyWith(fontSize: 14.sp),
      ),
    );
  }
}
