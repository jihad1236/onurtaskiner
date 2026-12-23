import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/outline_pill_button.dart';

/// Extra services chosen for the booking.
class ServicesSection extends StatelessWidget {
  const ServicesSection({
    required this.available,
    required this.selected,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  final List<String> available;
  final List<String> selected;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;

  Future<void> _pick(BuildContext context) async {
    final remaining = [
      for (final service in available)
        if (!selected.contains(service)) service,
    ];
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final service in remaining)
              ListTile(
                title: Text(service),
                onTap: () => Navigator.pop(sheetContext, service),
              ),
          ],
        ),
      ),
    );
    if (picked != null) onAdd(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(AppStrings.additionalServices, style: theme.textTheme.titleMedium),
        SizedBox(height: 8.h),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8.w,
          children: [
            for (final service in selected)
              InputChip(
                label: Text(service),
                shape: const StadiumBorder(),
                onDeleted: () => onRemove(service),
              ),
          ],
        ),
        if (selected.length < available.length)
          OutlinePillButton(
            label: AppStrings.addService,
            onPressed: () => _pick(context),
          ),
      ],
    );
  }
}
