import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';

/// Picks the photo shown on the card.
class PhotoDropBox extends StatelessWidget {
  const PhotoDropBox({required this.fileName, required this.onTap, super.key});

  /// Name of the picked file, if any.
  final String? fileName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      child: Column(
        children: [
          Icon(Icons.cloud_upload_outlined, size: 28.r),
          SizedBox(height: 4.h),
          Text(
            fileName ?? AppStrings.selectFile,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium,
          ),
          Text(AppStrings.supportedFormats, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
