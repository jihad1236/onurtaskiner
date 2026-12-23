import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/user_profile.dart';
import 'profile_field.dart';

class EditProfileForm extends StatefulWidget {
  const EditProfileForm({
    required this.profile,
    required this.onSave,
    this.isSaving = false,
    super.key,
  });

  final UserProfile profile;
  final ValueChanged<UserProfile> onSave;
  final bool isSaving;

  @override
  State<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _firstName = TextEditingController(text: widget.profile.firstName);
  late final _lastName = TextEditingController(text: widget.profile.lastName);
  late final _email = TextEditingController(text: widget.profile.email);
  late final _country = TextEditingController(text: widget.profile.country);
  late final _city = TextEditingController(text: widget.profile.city);

  @override
  void dispose() {
    for (final controller in [_firstName, _lastName, _email, _country, _city]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave(
      UserProfile(
        firstName: _firstName.text,
        lastName: _lastName.text,
        email: _email.text,
        country: _country.text,
        city: _city.text,
        image: widget.profile.image,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            ProfileField(
              label: AppStrings.firstName,
              controller: _firstName,
              validator: (value) =>
                  Validators.required(value, AppStrings.firstName),
            ),
            ProfileField(label: AppStrings.lastName, controller: _lastName),
            ProfileField(
              label: AppStrings.email,
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),
            ProfileField(label: AppStrings.country, controller: _country),
            ProfileField(label: AppStrings.city, controller: _city),
            SizedBox(height: 24.h),
            AppButton(
              label: AppStrings.saveProfileLabel,
              isLoading: widget.isSaving,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
