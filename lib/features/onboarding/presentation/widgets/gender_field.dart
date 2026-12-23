import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/gender.dart';
import '../models/gender_ui.dart';

class GenderField extends StatelessWidget {
  const GenderField({required this.value, required this.onChanged, super.key});

  final Gender? value;
  final ValueChanged<Gender> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Gender>(
      initialValue: value,
      decoration: const InputDecoration(labelText: AppStrings.gender),
      icon: const AppIcon(AppAssets.iconChevronDown, size: 16),
      items: [
        for (final gender in Gender.values)
          DropdownMenuItem(value: gender, child: Text(gender.label)),
      ],
      onChanged: (gender) {
        if (gender != null) onChanged(gender);
      },
    );
  }
}
