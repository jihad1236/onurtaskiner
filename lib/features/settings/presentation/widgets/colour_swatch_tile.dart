import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/accent_color.dart';
import '../models/accent_color_ui.dart';

class ColourSwatchTile extends StatelessWidget {
  const ColourSwatchTile({
    required this.accent,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final AccentColor accent;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: accent.label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.bottomLeft,
          padding: EdgeInsets.all(6.r),
          decoration: BoxDecoration(
            color: accent.color,
            borderRadius: BorderRadius.circular(8.r),
            border: isSelected
                ? Border.all(
                    width: 2,
                    color: Theme.of(context).colorScheme.onSurface,
                  )
                : null,
          ),
          child: isSelected
              ? Icon(Icons.check_circle, size: 18.r, color: AppColors.white)
              : null,
        ),
      ),
    );
  }
}
