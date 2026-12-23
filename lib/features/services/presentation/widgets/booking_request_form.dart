import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/availability_calendar.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../../../core/widgets/picker_field.dart';
import '../../../../core/widgets/select_field.dart';
import '../../domain/entities/booking_request.dart';
import '../../domain/entities/provider_profile.dart';
import 'availability_legend.dart';

/// Calendar and event details. The typed values stay local until sent.
class BookingRequestForm extends StatefulWidget {
  const BookingRequestForm({
    required this.profile,
    required this.isSending,
    required this.onSend,
    super.key,
  });

  final ProviderProfile profile;
  final bool isSending;
  final ValueChanged<BookingRequest> onSend;

  @override
  State<BookingRequestForm> createState() => _BookingRequestFormState();
}

class _BookingRequestFormState extends State<BookingRequestForm> {
  final _formKey = GlobalKey<FormState>();
  final _eventName = TextEditingController();
  final _plannerName = TextEditingController();
  final _venue = TextEditingController();
  final _location = TextEditingController();
  final _guests = TextEditingController();
  String _eventType = AppStrings.hireEventTypes.first;
  TimeOfDay _start = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay _end = const TimeOfDay(hour: 16, minute: 0);

  late final DateTime _today = DateUtils.dateOnly(DateTime.now());
  late final DateTime _lastDate = DateUtils.addDaysToDate(_today, 365);
  late DateTime _date = _firstFreeDay();

  DateTime _firstFreeDay() {
    var day = _today;
    while (widget.profile.bookedDays.contains(day)) {
      day = DateUtils.addDaysToDate(day, 1);
    }
    return day;
  }

  @override
  void dispose() {
    for (final controller in [
      _eventName,
      _plannerName,
      _venue,
      _location,
      _guests,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: _today,
      lastDate: _lastDate,
      selectableDayPredicate: (day) =>
          !widget.profile.bookedDays.contains(DateUtils.dateOnly(day)),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _start : _end,
    );
    if (picked == null || !mounted) return;
    setState(() => isStart ? _start = picked : _end = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    DateTime at(TimeOfDay time) =>
        DateTime(_date.year, _date.month, _date.day, time.hour, time.minute);

    widget.onSend(
      BookingRequest(
        providerId: widget.profile.provider.id,
        eventName: _eventName.text.trim(),
        plannerName: _plannerName.text.trim(),
        venue: _venue.text.trim(),
        location: _location.text.trim(),
        startsAt: at(_start),
        endsAt: at(_end),
        guests: int.parse(_guests.text.trim()),
        eventType: _eventType,
      ),
    );
  }

  String? _required(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.hireRequired : null;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final gap = SizedBox(height: 16.h);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AvailabilityCalendar(
            firstDate: _today,
            lastDate: _lastDate,
            selected: _date,
            booked: widget.profile.bookedDays,
            onSelected: (date) => setState(() => _date = date),
          ),
          SizedBox(height: 8.h),
          const AvailabilityLegend(),
          SizedBox(height: 12.h),
          InfoPanel(
            highlightValues: true,
            rows: [
              (AppStrings.hireSelectedDate, Formatters.date(_date)),
              (
                AppStrings.hirePrice,
                Formatters.currency(widget.profile.provider.price),
              ),
            ],
          ),
          gap,
          AppTextField(
            label: AppStrings.hireEventName,
            hint: AppStrings.hireEventName,
            controller: _eventName,
            validator: _required,
          ),
          gap,
          AppTextField(
            label: AppStrings.hirePlannerName,
            hint: AppStrings.hirePlannerHint,
            controller: _plannerName,
            validator: _required,
          ),
          gap,
          AppTextField(
            label: AppStrings.hireVenue,
            hint: AppStrings.hireVenueHint,
            controller: _venue,
            validator: _required,
          ),
          gap,
          AppTextField(
            label: AppStrings.location,
            hint: AppStrings.hireLocationHint,
            controller: _location,
            validator: _required,
          ),
          gap,
          Text(AppStrings.hireSetDate, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          PickerField(
            icon: AppAssets.iconCalendar,
            caption: AppStrings.hireSelectDay,
            value: Formatters.date(_date),
            onTap: _pickDate,
          ),
          gap,
          Text(AppStrings.hireSetTime, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: PickerField(
                  icon: AppAssets.iconClock,
                  caption: AppStrings.hireStartTime,
                  value: _start.format(context),
                  onTap: () => _pickTime(isStart: true),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: PickerField(
                  icon: AppAssets.iconClock,
                  caption: AppStrings.hireEndTime,
                  value: _end.format(context),
                  onTap: () => _pickTime(isStart: false),
                ),
              ),
            ],
          ),
          gap,
          AppTextField(
            label: AppStrings.hireGuests,
            hint: AppStrings.hireGuestsHint,
            controller: _guests,
            keyboardType: TextInputType.number,
            validator: (value) => (int.tryParse(value?.trim() ?? '') ?? 0) > 0
                ? null
                : AppStrings.hireGuestsInvalid,
          ),
          gap,
          Text(AppStrings.hireEventType, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          SelectField<String>(
            value: _eventType,
            options: AppStrings.hireEventTypes,
            labelOf: (type) => type,
            onChanged: (type) => setState(() => _eventType = type),
          ),
          SizedBox(height: 24.h),
          AppButton(
            label: AppStrings.hireSendRequest,
            isLoading: widget.isSending,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
