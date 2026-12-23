import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../providers/team_controllers.dart';

/// A venue whose team can be managed. The app supplies these.
typedef TeamVenue = ({String id, String name, String location, String? image});

/// Root of the venue owner's Team tab.
class TeamVenuesScreen extends ConsumerWidget {
  const TeamVenuesScreen({
    required this.venues,
    required this.onManageShift,
    super.key,
  });

  final List<TeamVenue> venues;
  final ValueChanged<String> onManageShift;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final members = ref.watch(teamMembersProvider).value ?? const [];

    return Scaffold(
      appBar: const AppPageBar(title: AppStrings.myVenues),
      body: venues.isEmpty
          ? const EmptyState(
              icon: AppAssets.iconVenueType,
              title: AppStrings.noTeamVenues,
            )
          : ListView(
              padding: EdgeInsets.all(20.r),
              children: [
                for (final venue in venues)
                  Container(
                    margin: EdgeInsets.only(bottom: 16.h),
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: AppImage(
                            venue.image ?? AppAssets.venueHall,
                            width: double.infinity,
                            height: 160.h,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(venue.name, style: theme.textTheme.titleMedium),
                        Text(venue.location, style: theme.textTheme.bodySmall),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Text(
                              '${members.where((m) => m.venueId == venue.id).length} '
                              '${AppStrings.employeeSuffix}',
                              style: theme.textTheme.labelMedium,
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: AppButton(
                                label: AppStrings.manageShift,

                                backgroundColor: theme.colorScheme.secondary,
                                onPressed: () => onManageShift(venue.id),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}
