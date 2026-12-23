import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';

/// Search field with a filter button. Without [onChanged] a tap on the field
/// calls [onTap] instead of typing.
class VenueSearchBar extends StatelessWidget {
  const VenueSearchBar({
    required this.onFilter,
    required this.onMic,
    this.onTap,
    this.onChanged,
    super.key,
  });

  final VoidCallback onFilter;
  final VoidCallback onMic;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: TextField(
            readOnly: onChanged == null,
            autofocus: onChanged != null,
            onTap: onTap,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              filled: true,
              fillColor: colors.surfaceContainerHighest,
              suffixIcon: IconButton(
                onPressed: onMic,
                color: colors.secondary,
                icon: const AppIcon(AppAssets.iconMic),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        IconButton.filled(
          onPressed: onFilter,
          style: IconButton.styleFrom(
            backgroundColor: colors.surfaceContainerHighest,
            foregroundColor: colors.onSurface,
            fixedSize: Size.square(48.r),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          icon: const AppIcon(AppAssets.iconFilter),
        ),
      ],
    );
  }
}
