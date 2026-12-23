import 'package:flutter/material.dart';

import '../../../../core/widgets/app_button.dart';

/// Stays disabled until every one of [fields] has text.
class FilledFormButton extends StatelessWidget {
  const FilledFormButton({
    required this.label,
    required this.fields,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final List<TextEditingController> fields;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge(fields),
      builder: (context, _) => AppButton(
        label: label,
        isLoading: isLoading,
        onPressed: fields.every((field) => field.text.isNotEmpty)
            ? onPressed
            : null,
      ),
    );
  }
}
