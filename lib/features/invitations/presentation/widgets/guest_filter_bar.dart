import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/guest.dart';
import '../../domain/entities/guest_status.dart';
import '../models/guest_status_ui.dart';

/// Counts per answer. Tapping one shows only those guests.
class GuestFilterBar extends StatelessWidget {
  const GuestFilterBar({
    required this.guests,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<Guest> guests;

  /// `null` shows everyone invited.
  final GuestStatus? selected;
  final ValueChanged<GuestStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget item(GuestStatus? status) {
      final count = status == null
          ? guests.length
          : guests.where((guest) => guest.status == status).length;
      return Expanded(
        child: InkWell(
          onTap: () => onSelected(status),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Text(
              '${status?.label ?? AppStrings.invited} $count',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelLarge?.copyWith(
                color: status?.color,
                decoration: status == selected
                    ? TextDecoration.underline
                    : null,
              ),
            ),
          ),
        ),
      );
    }

    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Row(
          children: [
            item(null),
            for (final status in GuestStatus.values) item(status),
          ],
        ),
      ),
    );
  }
}
