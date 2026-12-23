import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/select_field.dart';
import '../../domain/entities/decoration_category.dart';
import '../models/booking_ui.dart';

/// Floor plan and decoration drop-downs. Locked on the free plan.
class DecorationSection extends StatelessWidget {
  const DecorationSection({
    required this.plan,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.isLocked = false,
    super.key,
  });

  final String plan;
  final Map<DecorationCategory, List<String>> options;
  final Map<DecorationCategory, String> selected;
  final void Function(DecorationCategory, String) onChanged;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(AppStrings.decoration, style: textTheme.titleMedium),
            if (isLocked) ...[
              SizedBox(width: 8.w),
              const Icon(Icons.lock, size: 18),
            ],
          ],
        ),
        if (isLocked)
          Text(AppStrings.decorationLocked, style: textTheme.bodySmall),
        SizedBox(height: 12.h),
        Opacity(
          opacity: isLocked ? 0.4 : 1,
          child: IgnorePointer(
            ignoring: isLocked,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(plan, height: 220.h, fit: BoxFit.cover),
                ),
                for (final MapEntry(:key, :value) in options.entries)
                  Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(key.label, style: textTheme.bodyMedium),
                        ),
                        SizedBox(
                          width: 160.w,
                          child: SelectField<String>(
                            value: selected[key],
                            options: value,
                            labelOf: (option) => option,
                            onChanged: (option) => onChanged(key, option),
                            hint: 'None',
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
