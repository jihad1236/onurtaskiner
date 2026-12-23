import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../responsive/sizer.dart';
import '../theme/app_theme.dart';
import 'app_icon.dart';

/// A filled drop-down. The caller keeps the selected value.
class SelectField<T> extends StatelessWidget {
  const SelectField({
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
    this.hint,
    super.key,
  });

  final T? value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.isTinted
            ? theme.colorScheme.primary.withValues(alpha: 0.12)
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          hint: hint == null ? null : Text(hint!),
          icon: const AppIcon(AppAssets.iconChevronDown, size: 16),
          dropdownColor: theme.colorScheme.surfaceContainerHighest,
          style: theme.textTheme.bodyMedium,
          items: [
            for (final option in options)
              DropdownMenuItem(value: option, child: Text(labelOf(option))),
          ],
          onChanged: (selected) {
            if (selected != null) onChanged(selected);
          },
        ),
      ),
    );
  }
}
