import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/planned_event.dart';
import 'countdown_row.dart';
import 'event_meta.dart';
import 'event_thumbnail.dart';
import 'open_arrow_button.dart';

class NextEventCard extends StatelessWidget {
  const NextEventCard({required this.event, required this.onOpen, super.key});

  final PlannedEvent event;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EventThumbnail(image: event.image, size: 64),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      event.subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.primaryLight,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    EventMeta(
                      date: event.date,
                      city: event.city,
                      color: AppColors.primaryLight,
                    ),
                  ],
                ),
              ),
              OpenArrowButton(onPressed: onOpen),
            ],
          ),
          SizedBox(height: 12.h),
          CountdownRow(target: event.date),
        ],
      ),
    );
  }
}
