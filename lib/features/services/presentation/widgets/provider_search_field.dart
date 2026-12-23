import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_icon.dart';

class ProviderSearchField extends StatelessWidget {
  const ProviderSearchField({
    required this.hint,
    required this.onChanged,
    super.key,
  });

  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    void comingSoon() => showComingSoon(context);

    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: colors.surfaceContainerHighest,
              suffixIcon: IconButton(
                onPressed: comingSoon,
                color: colors.secondary,
                icon: const AppIcon(AppAssets.iconMic),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        IconButton.filled(
          onPressed: comingSoon,
          style: IconButton.styleFrom(
            backgroundColor: colors.surfaceContainerHighest,
            foregroundColor: colors.onSurface,
            fixedSize: Size.square(48.r),
          ),
          icon: const AppIcon(AppAssets.iconFilter),
        ),
      ],
    );
  }
}
