import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/map_preview.dart';
import '../../../../core/widgets/media_picker_sheet.dart';
import '../../domain/entities/owned_venue.dart';
import '../../domain/entities/venue_draft.dart';
import '../../domain/entities/venue_options.dart';
import 'option_checkboxes.dart';
import 'venue_cover_header.dart';

/// Every field of a venue, for setting up, adding and editing one.
class VenueForm extends StatefulWidget {
  const VenueForm({
    required this.title,
    required this.submitLabel,
    required this.onSubmit,
    required this.onBack,
    this.venue,
    this.onSkip,
    super.key,
  });

  final String title;
  final String submitLabel;

  /// Completes once the venue has been saved or has failed.
  final Future<void> Function(VenueDraft) onSubmit;
  final VoidCallback onBack;
  final OwnedVenue? venue;

  /// Offered only while setting up.
  final VoidCallback? onSkip;

  @override
  State<VenueForm> createState() => _VenueFormState();
}

class _VenueFormState extends State<VenueForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.venue?.name);
  late final _location = TextEditingController(text: widget.venue?.location);
  late final _guests = TextEditingController(
    text: widget.venue?.guests.toString() ?? '',
  );
  late String? _cover = widget.venue?.coverImage;
  late String? _plan = widget.venue?.planImage;
  late final Set<String> _amenities = {...?widget.venue?.amenities};
  late final Map<String, Set<String>> _decorations = {
    for (final category in VenueOptions.decorations.keys)
      category: {...?widget.venue?.decorations[category]},
  };
  bool _isSaving = false;

  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    _guests.dispose();
    super.dispose();
  }

  Future<void> _pick(ValueChanged<String> use) async {
    final file = await pickMedia(context, mode: MediaPickerMode.photo);
    if (file != null && mounted) setState(() => use(file.path));
  }

  void _toggle(Set<String> set, String value) => setState(() {
    if (!set.remove(value)) set.add(value);
  });

  Future<void> _addAmenity() async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const _AmenityDialog(),
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    setState(() => _amenities.add(name.trim()));
  }

  Future<void> _submit() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    await widget.onSubmit(
      VenueDraft(
        id: widget.venue?.id,
        name: _name.text,
        location: _location.text,
        guests: int.tryParse(_guests.text) ?? 0,
        coverImage: _cover,
        planImage: _plan,
        amenities: _amenities,
        decorations: {
          for (final entry in _decorations.entries)
            if (entry.value.isNotEmpty) entry.key: entry.value,
        },
      ),
    );
    if (mounted) setState(() => _isSaving = false);
  }

  Widget _editButton(VoidCallback onPressed) => IconButton.filled(
    onPressed: onPressed,
    tooltip: AppStrings.changePicture,
    style: IconButton.styleFrom(
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.white,
    ),
    icon: const AppIcon(AppAssets.iconEdit, size: 16),
  );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final extras = {
      ...VenueOptions.extraAmenities,
      // Amenities the owner typed in stay listed.
      ..._amenities.where((item) => !VenueOptions.amenities.contains(item)),
    };
    Widget chips(Iterable<String> items) => Wrap(
      spacing: 8.w,
      children: [
        for (final item in items)
          FilterChip(
            label: Text(item),
            selected: _amenities.contains(item),
            onSelected: (_) => _toggle(_amenities, item),
          ),
      ],
    );

    return Form(
      key: _formKey,
      // Not a ListView: off-screen fields must stay alive for validation.
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VenueCoverHeader(
              image: _cover ?? AppAssets.venueHall,
              title: widget.title,
              onBack: widget.onBack,
              action: _editButton(() => _pick((path) => _cover = path)),
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: AppStrings.venueName,
                    ),
                    validator: (value) => Validators.required(
                      value?.trim(),
                      AppStrings.venueName,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    controller: _location,
                    decoration: const InputDecoration(
                      labelText: AppStrings.venueLocation,
                    ),
                    validator: (value) => Validators.required(
                      value?.trim(),
                      AppStrings.venueLocation,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(AppStrings.selectFromMap, style: textTheme.titleMedium),
                  SizedBox(height: 8.h),
                  const MapPreview(),
                  SizedBox(height: 16.h),
                  TextFormField(
                    controller: _guests,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: const InputDecoration(
                      labelText: AppStrings.numberOfGuests,
                    ),
                    validator: (value) => (int.tryParse(value ?? '') ?? 0) > 0
                        ? null
                        : Validators.required('', AppStrings.numberOfGuests),
                  ),
                  SizedBox(height: 24.h),
                  Text(AppStrings.venueAmenities, style: textTheme.titleLarge),
                  SizedBox(height: 8.h),
                  chips(VenueOptions.amenities),
                  SizedBox(height: 8.h),
                  Text(AppStrings.selectFromHere, style: textTheme.titleMedium),
                  SizedBox(height: 8.h),
                  chips(extras),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton.filled(
                      onPressed: _addAmenity,
                      tooltip: AppStrings.addAmenity,
                      icon: const Icon(Icons.add),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    AppStrings.seatingArrangement,
                    style: textTheme.titleLarge,
                  ),
                  SizedBox(height: 8.h),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: AppImage(
                          _plan ?? AppAssets.decorationPlan,
                          width: double.infinity,
                          height: 220.h,
                        ),
                      ),
                      Positioned(
                        right: 8.w,
                        bottom: 8.h,
                        child: _editButton(() => _pick((path) => _plan = path)),
                      ),
                    ],
                  ),
                  for (final entry in VenueOptions.decorations.entries)
                    OptionCheckboxes(
                      title: entry.key,
                      options: entry.value,
                      selected: _decorations[entry.key]!,
                      onToggle: (option) =>
                          _toggle(_decorations[entry.key]!, option),
                    ),
                  SizedBox(height: 24.h),
                  AppButton(
                    label: widget.submitLabel,
                    height: 52,
                    isLoading: _isSaving,
                    onPressed: _submit,
                  ),
                  if (widget.onSkip != null) ...[
                    SizedBox(height: 12.h),
                    AppButton(
                      label: AppStrings.skip,
                      height: 52,
                      outlined: true,
                      onPressed: widget.onSkip,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmenityDialog extends StatefulWidget {
  const _AmenityDialog();

  @override
  State<_AmenityDialog> createState() => _AmenityDialogState();
}

class _AmenityDialogState extends State<_AmenityDialog> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.addAmenity),
      content: TextField(
        controller: _name,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(labelText: AppStrings.amenityName),
        onSubmitted: (value) => Navigator.pop(context, value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _name.text),
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }
}
