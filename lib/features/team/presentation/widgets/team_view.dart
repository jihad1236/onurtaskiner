import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/team_controllers.dart';
import 'member_row.dart';

/// The people who work at one venue.
class TeamView extends ConsumerStatefulWidget {
  const TeamView({
    required this.venueId,
    required this.onAddMember,
    required this.onEditMember,
    super.key,
  });

  final String venueId;
  final VoidCallback onAddMember;
  final ValueChanged<String> onEditMember;

  @override
  ConsumerState<TeamView> createState() => _TeamViewState();
}

class _TeamViewState extends ConsumerState<TeamView> {
  String _query = '';

  Future<void> _add() async {
    final manually = await showModalBottomSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text(AppStrings.addMemberManually),
              onTap: () => Navigator.pop(context, true),
            ),
            ListTile(
              leading: const Icon(Icons.contacts),
              title: const Text(AppStrings.addMemberFromContacts),
              onTap: () => Navigator.pop(context, false),
            ),
          ],
        ),
      ),
    );
    if (manually == null || !mounted) return;
    manually ? widget.onAddMember() : showComingSoon(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        tooltip: AppStrings.addTeamMember,
        child: const Icon(Icons.add),
      ),
      body: LoadableView(
        value: ref.watch(teamMembersProvider),
        onRetry: () => ref.invalidate(teamMembersProvider),
        builder: (all) {
          final members = [
            for (final member in all)
              if (member.venueId == widget.venueId) member,
          ];
          final query = _query.trim().toLowerCase();
          final shown = [
            for (final member in members)
              if ('${member.fullName} ${member.position}'
                  .toLowerCase()
                  .contains(query))
                member,
          ];

          return ListView(
            padding: EdgeInsets.all(20.r),
            children: [
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: AppStrings.searchEmployee,
                  suffixIcon: Icon(Icons.search),
                ),
              ),
              SizedBox(height: 16.h),
              if (members.isEmpty)
                const EmptyState(
                  icon: AppAssets.iconAccount,
                  title: AppStrings.noTeamMembers,
                )
              else ...[
                Text(
                  '${members.length} ${AppStrings.membersSuffixTeam}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                SizedBox(height: 8.h),
                for (final member in shown)
                  MemberRow(
                    member: member,
                    onTap: () => widget.onEditMember(member.id),
                    trailing: const AppIcon(AppAssets.iconEdit, size: 18),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
