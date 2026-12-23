import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/map_preview.dart';
import '../../domain/entities/gender.dart';
import '../../domain/entities/onboarding_role.dart';
import '../providers/profile_setup_controller.dart';
import '../providers/selected_role_provider.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/category_grid.dart';
import '../widgets/gender_field.dart';
import '../widgets/upgrade_banner.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({required this.onCompleted, super.key});

  final VoidCallback onCompleted;

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _location = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(profileSetupControllerProvider.notifier)
        .submit(name: _name.text, location: _location.text);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileSetupControllerProvider);
    final controller = ref.read(profileSetupControllerProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    ref.listen(profileSetupControllerProvider, (_, next) {
      if (next.failure case final failure?) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      } else if (next.isSaved) {
        widget.onCompleted();
      }
    });

    final screen = Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profileSetup)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          // Not a ListView: off-screen fields must stay alive for validation.
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AvatarPicker(
                  path: state.avatarPath,
                  onPicked: controller.setAvatar,
                ),
                SizedBox(height: 20.h),
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: AppStrings.name,
                    hintText: AppStrings.nameHint,
                  ),
                  validator: (value) =>
                      Validators.required(value, AppStrings.name),
                ),
                SizedBox(height: 16.h),
                GenderField(
                  value: state.gender,
                  onChanged: controller.selectGender,
                ),
                SizedBox(height: 16.h),
                TextFormField(
                  controller: _location,
                  decoration: const InputDecoration(
                    labelText: AppStrings.location,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(AppStrings.selectFromMap, style: textTheme.titleMedium),
                SizedBox(height: 8.h),
                const MapPreview(),
                // Event preferences only shape what a planner is shown.
                if (ref.watch(selectedRoleProvider) ==
                    OnboardingRole.eventPlanner) ...[
                  SizedBox(height: 28.h),
                  Text(AppStrings.eventPreference, style: textTheme.titleLarge),
                  SizedBox(height: 16.h),
                  CategoryGrid(
                    selected: state.preferences,
                    onToggle: controller.togglePreference,
                  ),
                ],
                SizedBox(height: 24.h),
                UpgradeBanner(onUpgrade: () => showComingSoon(context)),
                SizedBox(height: 24.h),
                AppButton(
                  label: AppStrings.continueLabel,
                  isLoading: state.isSaving,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // The app only turns pink once the profile is saved, so preview it here.
    // Builder gives the screen's own lookups the previewed theme.
    if (state.gender != Gender.female) return screen;
    final preview = Theme.of(context).brightness == Brightness.dark
        ? AppTheme.dark(AppColors.pink)
        : AppTheme.light(AppColors.pink);
    return Theme(data: preview, child: screen);
  }
}
