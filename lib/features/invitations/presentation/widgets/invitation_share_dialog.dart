import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';

/// QR code guests scan to open the invitation. The code is a sample picture.
class InvitationShareDialog extends StatelessWidget {
  const InvitationShareDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppAssets.invitationQr, height: 200.r),
            SizedBox(height: 20.h),
            FilledButton.icon(
              onPressed: () {
                showComingSoon(context);
                Navigator.pop(context);
              },
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.share, size: 18),
              label: const Text(AppStrings.share),
            ),
          ],
        ),
      ),
    );
  }
}
