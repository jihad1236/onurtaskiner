import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/team_member.dart';
import 'member_row.dart';

/// Picks who works a shift, or returns `null` when dismissed.
Future<Set<String>?> pickMembers(
  BuildContext context, {
  required List<TeamMember> members,
  required Set<String> selected,
}) => showModalBottomSheet<Set<String>>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => _MemberPicker(members: members, selected: selected),
);

class _MemberPicker extends StatefulWidget {
  const _MemberPicker({required this.members, required this.selected});

  final List<TeamMember> members;
  final Set<String> selected;

  @override
  State<_MemberPicker> createState() => _MemberPickerState();
}

class _MemberPickerState extends State<_MemberPicker> {
  late final Set<String> _selected = {...widget.selected};
  String _query = '';

  void _toggle(String id) => setState(() {
    if (!_selected.remove(id)) _selected.add(id);
  });

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20.w,
        20.h,
        20.w,
        20.h + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${widget.members.length} ${AppStrings.membersSuffixTeam}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 12.h),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: const InputDecoration(
              hintText: AppStrings.searchEmployee,
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: ListView(
              children: [
                if (widget.members.isEmpty)
                  const Center(child: Text(AppStrings.noEmployeesToAdd)),
                for (final member in widget.members)
                  if (member.fullName.toLowerCase().contains(query))
                    MemberRow(
                      member: member,
                      onTap: () => _toggle(member.id),
                      trailing: Checkbox(
                        value: _selected.contains(member.id),
                        onChanged: (_) => _toggle(member.id),
                      ),
                    ),
              ],
            ),
          ),
          AppButton(
            label: AppStrings.addEmployee,
            height: 48,
            onPressed: () => Navigator.pop(context, _selected),
          ),
        ],
      ),
    );
  }
}
