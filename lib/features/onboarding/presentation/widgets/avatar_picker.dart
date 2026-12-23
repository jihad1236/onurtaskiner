import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/media_picker_sheet.dart';

class AvatarPicker extends StatelessWidget {
  const AvatarPicker({required this.path, required this.onPicked, super.key});

  final String? path;
  final ValueChanged<String> onPicked;

  Future<void> _pick(BuildContext context) async {
    final file = await pickMedia(context, mode: MediaPickerMode.photo);
    if (file != null && context.mounted) onPicked(file.path);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: GestureDetector(
        onTap: () => _pick(context),
        child: Stack(
          children: [
            CircleAvatar(
              radius: 50.r,
              backgroundColor: colors.outline,
              backgroundImage: path == null ? null : FileImage(File(path!)),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 15.r,
                backgroundColor: AppColors.secondary,
                foregroundColor: colors.onSecondary,
                child: AppIcon(AppAssets.iconEdit, size: 16.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
