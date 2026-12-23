import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../providers/reset_channel.dart';

class ResetChannelToggle extends StatelessWidget {
  const ResetChannelToggle({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final ResetChannel selected;
  final ValueChanged<ResetChannel> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12.w,
      children: [
        for (final channel in ResetChannel.values)
          ChoiceChip(
            label: Text(
              channel == ResetChannel.email
                  ? AppStrings.email
                  : AppStrings.phone,
            ),
            selected: channel == selected,
            showCheckmark: false,
            onSelected: (_) => onSelected(channel),
          ),
      ],
    );
  }
}
