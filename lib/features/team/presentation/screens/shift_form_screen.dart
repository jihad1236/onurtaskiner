import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/team_controllers.dart';
import '../widgets/shift_form.dart';

/// Creates a shift on [date], or edits [shiftId].
class ShiftFormScreen extends ConsumerWidget {
  const ShiftFormScreen({
    required this.venueId,
    required this.onDone,
    this.shiftId,
    this.date,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final String? shiftId;
  final DateTime? date;
  final VoidCallback onDone;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(
        title: shiftId == null ? AppStrings.createShift : AppStrings.editShift,
        onBack: onDone,
      ),
      bottomNavigationBar: bottomNavigationBar,
      body: shiftId == null
          ? ShiftForm(venueId: venueId, date: date, onDone: onDone)
          : LoadableView(
              value: ref.watch(shiftsProvider),
              onRetry: () => ref.invalidate(shiftsProvider),
              builder: (shifts) {
                for (final shift in shifts) {
                  if (shift.id == shiftId) {
                    return ShiftForm(
                      venueId: venueId,
                      shift: shift,
                      onDone: onDone,
                    );
                  }
                }
                return const EmptyState(
                  icon: AppAssets.iconCalendar,
                  title: AppStrings.shiftNotFound,
                );
              },
            ),
    );
  }
}
