import 'package:flutter/material.dart';

/// Full-width primary button with a loading state.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.height = 60,
    this.backgroundColor,
    this.outlined = false,
    super.key,
  });

  final String label;

  /// `null` disables the button.
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double height;

  /// Overrides the theme primary, for the gold call-to-action.
  final Color? backgroundColor;

  /// The quieter second action, such as "Cancel".
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: outlined
            ? ElevatedButton.styleFrom(
                backgroundColor: scheme.surface,
                foregroundColor: scheme.onSurface,
                side: BorderSide(color: scheme.primary),
              )
            : backgroundColor == null
            ? null
            : ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        child: isLoading
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(label),
                ],
              ),
      ),
    );
  }
}
