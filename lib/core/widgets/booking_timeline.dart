import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../responsive/sizer.dart';
import '../theme/app_colors.dart';

/// Request → Pending → Confirmed → Completed.
class BookingTimeline extends StatelessWidget {
  const BookingTimeline({required this.reached, super.key});

  /// How many of the four steps are done.
  final int reached;

  static const _steps = [
    AppStrings.timelineRequest,
    AppStrings.timelinePending,
    AppStrings.confirmed,
    AppStrings.timelineCompleted,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    Widget line(bool visible, bool done) => Expanded(
      child: Container(
        height: 4.h,
        color: !visible
            ? AppColors.transparent
            : done
            ? gold
            : AppColors.lightDivider,
      ),
    );

    return Column(
      children: [
        Text(
          AppStrings.bookingTimeline,
          style: theme.textTheme.labelLarge?.copyWith(color: gold),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            for (var i = 0; i < _steps.length; i++)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      _steps[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: i < reached ? gold : null,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        line(i > 0, i < reached),
                        CircleAvatar(
                          radius: 9.r,
                          backgroundColor: i < reached
                              ? gold
                              : AppColors.lightDivider,
                          child: i < reached
                              ? Icon(
                                  Icons.check,
                                  size: 12.r,
                                  color: AppColors.white,
                                )
                              : null,
                        ),
                        line(i < _steps.length - 1, i + 1 < reached),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
