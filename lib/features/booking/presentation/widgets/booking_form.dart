import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/availability_calendar.dart';
import '../../../../core/widgets/booking_timeline.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../../../core/widgets/picker_field.dart';
import '../../../../core/widgets/select_field.dart';
import '../../domain/entities/booking_draft.dart';
import '../../domain/entities/booking_form_options.dart';
import '../../domain/entities/decoration_category.dart';
import '../models/booking_ui.dart';
import 'decoration_section.dart';
import 'services_section.dart';

/// The request form. Its values stay local until it is submitted.
class BookingForm extends StatefulWidget {
  const BookingForm({
    required this.options,
    required this.isFreePlan,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
    super.key,
  });

  final BookingFormOptions options;
  final bool isFreePlan;
  final bool isSubmitting;
  final ValueChanged<BookingDraft> onSubmit;
  final VoidCallback onCancel;

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  static const _daysAhead = 365;

  final _formKey = GlobalKey<FormState>();
  final _eventName = TextEditingController();
  final _plannerName = TextEditingController();
  final _guests = TextEditingController();
  final _decorations = <DecorationCategory, String>{};
  final _services = <String>[];

  late final DateTime _today = DateUtils.dateOnly(DateTime.now());
  late DateTime _date = _firstFreeDay();
  late String _eventType = widget.options.eventTypes.first;
  var _start = const TimeOfDay(hour: 10, minute: 0);
  var _end = const TimeOfDay(hour: 16, minute: 0);

  DateTime _firstFreeDay() {
    var day = _today;
    while (widget.options.venue.bookedDates.contains(day)) {
      day = DateUtils.addDaysToDate(day, 1);
    }
    return day;
  }

  @override
  void dispose() {
    _eventName.dispose();
    _plannerName.dispose();
    _guests.dispose();
    super.dispose();
  }

  void _showError(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: _today,
      lastDate: DateUtils.addDaysToDate(_today, _daysAhead),
      selectableDayPredicate: (day) =>
          !widget.options.venue.bookedDates.contains(DateUtils.dateOnly(day)),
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
    if (!_formKey.currentState!.validate()) {
      _showError(AppStrings.fieldRequired);
      return;
    }
    final start = _start.hour * 60 + _start.minute;
    final end = _end.hour * 60 + _end.minute;
    if (end <= start) return _showError(AppStrings.endBeforeStart);

    widget.onSubmit(
      BookingDraft(
        venueId: widget.options.venue.id,
        eventName: _eventName.text.trim(),
        plannerName: _plannerName.text.trim(),
        date: _date,
        startMinutes: start,
        endMinutes: end,
        guests: int.parse(_guests.text.trim()),
        eventType: _eventType,
        decorations: Map.of(_decorations),
        services: List.of(_services),
      ),
    );
  }

  String? _required(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.fieldRequired : null;

  @override
  Widget build(BuildContext context) {
    final options = widget.options;
    final textTheme = Theme.of(context).textTheme;
    final gap = SizedBox(height: 16.h);
    String time(TimeOfDay value) => formatTime(value.hour * 60 + value.minute);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!widget.isFreePlan) ...[const BookingTimeline(reached: 1), gap],
          AppTextField(
            label: AppStrings.eventName,
            hint: AppStrings.eventName,
            controller: _eventName,
            validator: _required,
          ),
          gap,
          AppTextField(
            label: AppStrings.plannerName,
            hint: AppStrings.plannerNameHint,
            controller: _plannerName,
            validator: _required,
          ),
          gap,
          Text(AppStrings.setDate, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          PickerField(
            icon: AppAssets.iconCalendarSmall,
            caption: AppStrings.selectDay,
            value: formatDay(_date),
            onTap: _pickDate,
          ),
          gap,
          Text(AppStrings.setTime, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: PickerField(
                  icon: AppAssets.iconClock,
                  caption: AppStrings.startTime,
                  value: time(_start),
                  onTap: () => _pickTime(isStart: true),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: PickerField(
                  icon: AppAssets.iconClock,
                  caption: AppStrings.endTime,
                  value: time(_end),
                  onTap: () => _pickTime(isStart: false),
                ),
              ),
            ],
          ),
          gap,
          AppTextField(
            label: AppStrings.guestCount,
            hint: AppStrings.guestCountHint,
            controller: _guests,
            keyboardType: TextInputType.number,
            validator: (value) => (int.tryParse(value?.trim() ?? '') ?? 0) > 0
                ? null
                : AppStrings.guestsInvalid,
          ),
          gap,
          Text(AppStrings.eventType, style: textTheme.titleSmall),
          SizedBox(height: 8.h),
          SelectField<String>(
            value: _eventType,
            options: options.eventTypes,
            labelOf: (type) => type,
            onChanged: (type) => setState(() => _eventType = type),
          ),
          gap,
          if (!widget.isFreePlan) ...[
            AvailabilityCalendar(
              // The calendar keeps its own month, so rebuild it when the
              // date is changed from the field above.
              key: ValueKey(_date),
              firstDate: _today,
              lastDate: DateUtils.addDaysToDate(_today, _daysAhead),
              selected: _date,
              booked: options.venue.bookedDates,
              onSelected: (date) => setState(() => _date = date),
            ),
            gap,
            InfoPanel(
              highlightValues: true,
              rows: [
                (AppStrings.selectedDate, formatDay(_date)),
                (AppStrings.price, money(options.venue.pricePerDay)),
              ],
            ),
            gap,
          ],
          DecorationSection(
            plan: options.venue.decorationPlan,
            options: options.decorations,
            selected: _decorations,
            isLocked: widget.isFreePlan,
            onChanged: (category, value) =>
                setState(() => _decorations[category] = value),
          ),
          gap,
          ServicesSection(
            available: options.services,
            selected: _services,
            onAdd: (service) => setState(() => _services.add(service)),
            onRemove: (service) => setState(() => _services.remove(service)),
          ),
          SizedBox(height: 24.h),
          AppButton(
            label: AppStrings.continueLabel,
            isLoading: widget.isSubmitting,
            onPressed: _submit,
          ),
          SizedBox(height: 10.h),
          AppButton(
            label: AppStrings.cancelBooking,
            outlined: true,
            onPressed: widget.onCancel,
          ),
        ],
      ),
    );
  }
}
