import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import 'icon_label.dart';

/// Date and city of an event on one line.
class EventMeta extends StatelessWidget {
  const EventMeta({
    required this.date,
    required this.city,
    this.color,
    super.key,
  });

  final DateTime date;
  final String city;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16.w,
      children: [
        IconLabel(
          icon: AppAssets.iconCalendarSmall,
          label: Formatters.date(date),
          color: color,
        ),
        IconLabel(icon: AppAssets.iconLocationSmall, label: city, color: color),
      ],
    );
  }
}
