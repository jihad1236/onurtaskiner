import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/picker_field.dart';
import '../../domain/entities/shift.dart';
import '../../domain/entities/team_member.dart';
import '../providers/team_controllers.dart';
import 'member_picker_sheet.dart';
import 'member_row.dart';
import 'week_strip.dart';

class ShiftForm extends ConsumerStatefulWidget {
  const ShiftForm({
    required this.venueId,
    required this.onDone,
    this.shift,
    this.date,
    super.key,
  });

  final String venueId;
  final Shift? shift;
  final DateTime? date;
  final VoidCallback onDone;

  @override
  ConsumerState<ShiftForm> createState() => _ShiftFormState();
}

class _ShiftFormState extends ConsumerState<ShiftForm> {
  late final _name = TextEditingController(text: widget.shift?.name);
  late final Set<DateTime> _dates = {
    ...?widget.shift?.dates,
    if (widget.shift == null) DateUtils.dateOnly(widget.date ?? DateTime.now()),
  };
  late final Set<String> _memberIds = {...?widget.shift?.memberIds};
  late int _start = widget.shift?.startMinute ?? 9 * 60;
  late int _end = widget.shift?.endMinute ?? 17 * 60;
  bool _isBusy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Shift get _value => Shift(
    id: widget.shift?.id ?? '',
    venueId: widget.venueId,
    name: _name.text,
    startMinute: _start,
    endMinute: _end,
    dates: _dates,
    memberIds: _memberIds,
  );

  TimeOfDay _time(int minute) =>
      TimeOfDay(hour: minute ~/ 60, minute: minute % 60);

  Future<void> _pickTime(int current, ValueChanged<int> use) async {
    final time = await showTimePicker(
      context: context,
      initialTime: _time(current),
    );
    if (time != null && mounted) {
      setState(() => use(time.hour * 60 + time.minute));
    }
  }

  Future<void> _pickMembers(List<TeamMember> members) async {
    final picked = await pickMembers(
      context,
      members: members,
      selected: _memberIds,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _memberIds
        ..clear()
        ..addAll(picked);
    });
  }

  Future<void> _run(Future<Failure?> Function() change) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    final failure = await change();
    if (!mounted) return;
    setState(() => _isBusy = false);
    failure == null ? widget.onDone() : showFailure(context, failure);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final members = [
      for (final member
          in ref.watch(teamMembersProvider).value ?? const <TeamMember>[])
        if (member.venueId == widget.venueId) member,
    ];
    final duration = _value.durationMinutes;

    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        WeekStrip(
          initialDate: _dates.firstOrNull ?? DateTime.now(),
          selected: _dates,
          onTap: (date) => setState(() {
            if (!_dates.remove(date)) _dates.add(date);
          }),
        ),
        SizedBox(height: 20.h),
        PickerField(
          icon: AppAssets.iconClock,
          caption: AppStrings.startTime,
          value: _time(_start).format(context),
          onTap: () => _pickTime(_start, (value) => _start = value),
        ),
        SizedBox(height: 8.h),
        PickerField(
          icon: AppAssets.iconClock,
          caption: AppStrings.endTime,
          value: _time(_end).format(context),
          onTap: () => _pickTime(_end, (value) => _end = value),
        ),
        SizedBox(height: 12.h),
        Text(
          '${AppStrings.duration}: ${duration ~/ 60} hr'
          '${duration % 60 == 0 ? '' : ' ${duration % 60} min'}',
          style: textTheme.labelLarge,
        ),
        SizedBox(height: 16.h),
        TextField(
          controller: _name,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: AppStrings.shiftName),
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: Text(
                '${AppStrings.employees} (${_memberIds.length})',
                style: textTheme.titleMedium,
              ),
            ),
            IconButton.filled(
              onPressed: () => _pickMembers(members),
              tooltip: AppStrings.addEmployee,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        for (final member in members)
          if (_memberIds.contains(member.id))
            MemberRow(
              member: member,
              trailing: IconButton(
                onPressed: () => setState(() => _memberIds.remove(member.id)),
                tooltip: AppStrings.removeMember,
                icon: const Icon(Icons.close),
              ),
            ),
        SizedBox(height: 16.h),
        AppButton(
          label: widget.shift == null
              ? AppStrings.createShift
              : AppStrings.saveChanges,
          height: 48,
          isLoading: _isBusy,
          onPressed: () =>
              _run(() => ref.read(shiftsProvider.notifier).save(_value)),
        ),
        if (widget.shift case final shift?) ...[
          SizedBox(height: 12.h),
          AppButton(
            label: AppStrings.delete,
            height: 48,
            outlined: true,
            onPressed: _isBusy
                ? null
                : () => _run(
                    () => ref.read(shiftsProvider.notifier).delete(shift.id),
                  ),
          ),
        ],
      ],
    );
  }
}
