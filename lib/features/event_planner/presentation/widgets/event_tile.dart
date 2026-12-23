import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/planned_event.dart';
import 'event_meta.dart';
import 'event_status_chip.dart';
import 'event_thumbnail.dart';
import 'open_arrow_button.dart';

class EventTile extends StatelessWidget {
  const EventTile({required this.event, required this.onOpen, super.key});

  final PlannedEvent event;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              EventThumbnail(image: event.image),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            event.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge,
                          ),
                        ),
                        if (event.isVerified) ...[
                          SizedBox(width: 6.w),
                          AppIcon(
                            AppAssets.iconVerified,
                            size: 16.r,
                            keepColors: true,
                          ),
                        ],
                      ],
                    ),
                    Text(event.subtitle, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              OpenArrowButton(onPressed: onOpen),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: EventMeta(date: event.date, city: event.city),
              ),
              if (event.status case final status?)
                EventStatusChip(status: status),
            ],
          ),
        ],
      ),
    );
  }
}
