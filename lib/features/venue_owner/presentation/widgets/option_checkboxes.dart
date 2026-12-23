import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';

/// A titled group of tick boxes that wraps onto new lines.
class OptionCheckboxes extends StatelessWidget {
  const OptionCheckboxes({
    required this.title,
    required this.options,
    required this.selected,
    required this.onToggle,
    super.key,
  });

  final String title;
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Text(title, style: theme.textTheme.titleMedium),
        Wrap(
          spacing: 8.w,
          children: [
            for (final option in options)
              InkWell(
                onTap: () => onToggle(option),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: selected.contains(option),
                      visualDensity: VisualDensity.compact,
                      onChanged: (_) => onToggle(option),
                    ),
                    Text(option, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
