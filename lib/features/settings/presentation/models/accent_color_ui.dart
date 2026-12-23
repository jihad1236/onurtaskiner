import 'dart:ui';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/accent_color.dart';

extension AccentColorUi on AccentColor {
  Color get color => switch (this) {
    AccentColor.navy => AppColors.primary,
    AccentColor.gold => AppColors.secondary,
    AccentColor.pink => AppColors.pink,
    AccentColor.green => AppColors.swatchGreen,
    AccentColor.red => AppColors.swatchRed,
    AccentColor.blue => AppColors.swatchBlue,
    AccentColor.purple => AppColors.swatchPurple,
    AccentColor.orange => AppColors.swatchOrange,
    AccentColor.mint => AppColors.swatchMint,
    AccentColor.brown => AppColors.swatchBrown,
  };

  /// Read out by screen readers, as the swatch shows no text.
  String get label => switch (this) {
    AccentColor.navy => AppStrings.colourNavy,
    AccentColor.gold => AppStrings.colourGold,
    AccentColor.pink => AppStrings.colourPink,
    AccentColor.green => AppStrings.colourGreen,
    AccentColor.red => AppStrings.colourRed,
    AccentColor.blue => AppStrings.colourBlue,
    AccentColor.purple => AppStrings.colourPurple,
    AccentColor.orange => AppStrings.colourOrange,
    AccentColor.mint => AppStrings.colourMint,
    AccentColor.brown => AppStrings.colourBrown,
  };
}
