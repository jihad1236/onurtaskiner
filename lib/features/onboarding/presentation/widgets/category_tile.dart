import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    required this.label,
    required this.image,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final String image;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(radius: 50.r, backgroundImage: AssetImage(image)),
                if (isSelected)
                  Positioned(
                    top: 0,
                    right: 0,
                    // White backing shows through the tick cut-out.
                    child: CircleAvatar(
                      radius: 13.r,
                      backgroundColor: AppColors.white,
                      child: AppIcon(
                        AppAssets.iconCheckBadge,
                        size: 26.r,
                        keepColors: true,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
