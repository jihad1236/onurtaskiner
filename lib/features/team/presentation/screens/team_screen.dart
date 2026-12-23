import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../widgets/schedule_view.dart';
import '../widgets/team_view.dart';

/// Schedule and members of one venue.
class TeamScreen extends StatelessWidget {
  const TeamScreen({
    required this.venueId,
    required this.onBack,
    required this.onAddShift,
    required this.onEditShift,
    required this.onAddMember,
    required this.onEditMember,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final VoidCallback onBack;
  final ValueChanged<DateTime> onAddShift;
  final ValueChanged<String> onEditShift;
  final VoidCallback onAddMember;
  final ValueChanged<String> onEditMember;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppPageBar(title: AppStrings.navTeam, onBack: onBack),
        bottomNavigationBar: bottomNavigationBar,
        body: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: AppStrings.scheduleTab),
                Tab(text: AppStrings.myTeamTab),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ScheduleView(
                    venueId: venueId,
                    onAddShift: onAddShift,
                    onEditShift: onEditShift,
                  ),
                  TeamView(
                    venueId: venueId,
                    onAddMember: onAddMember,
                    onEditMember: onEditMember,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
