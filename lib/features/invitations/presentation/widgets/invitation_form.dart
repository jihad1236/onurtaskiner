import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/media_picker_sheet.dart';
import '../../domain/entities/invitation.dart';
import 'photo_drop_box.dart';

class InvitationForm extends StatefulWidget {
  const InvitationForm({
    required this.invitation,
    required this.isSaving,
    required this.onSave,
    super.key,
  });

  final Invitation invitation;
  final bool isSaving;
  final ValueChanged<Invitation> onSave;

  @override
  State<InvitationForm> createState() => _InvitationFormState();
}

class _InvitationFormState extends State<InvitationForm> {
  final _formKey = GlobalKey<FormState>();
  late final _subject = TextEditingController(text: widget.invitation.subject);
  late final _message = TextEditingController(text: widget.invitation.message);
  late var _photoPath = widget.invitation.photoPath;

  @override
  void dispose() {
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final file = await pickMedia(context, mode: MediaPickerMode.photo);
    if (file != null && mounted) setState(() => _photoPath = file.path);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave(
      Invitation(
        eventId: widget.invitation.eventId,
        subject: _subject.text.trim(),
        message: _message.text.trim(),
        photoPath: _photoPath,
      ),
    );
  }

  String? _required(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.fieldRequired : null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.all(20.r),
        children: [
          AppTextField(
            label: AppStrings.eventSubject,
            controller: _subject,
            validator: _required,
            labelColor: gold,
          ),
          SizedBox(height: 16.h),
          AppTextField(
            label: AppStrings.invitationLetter,
            hint: AppStrings.invitationLetterHint,
            controller: _message,
            validator: _required,
            maxLines: 8,
            labelColor: gold,
          ),
          SizedBox(height: 16.h),
          Text(
            AppStrings.addPhotos,
            style: theme.textTheme.titleSmall?.copyWith(color: gold),
          ),
          SizedBox(height: 8.h),
          PhotoDropBox(
            fileName: _photoPath?.split('/').last,
            onTap: _pickPhoto,
          ),
          SizedBox(height: 24.h),
          AppButton(
            label: AppStrings.saveChanges,
            isLoading: widget.isSaving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
