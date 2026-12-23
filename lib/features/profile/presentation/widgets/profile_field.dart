import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';

/// Filled field with the label inside, as on the edit profile screen.
class ProfileField extends StatelessWidget {
  const ProfileField({
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    // An underline border keeps the floating label inside the filled box.
    final border = UnderlineInputBorder(
      borderRadius: BorderRadius.circular(6.r),
      borderSide: BorderSide.none,
    );

    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          border: border,
          enabledBorder: border,
          focusedBorder: border,
        ),
      ),
    );
  }
}
