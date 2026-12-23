import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/service_provider.dart';
import 'icon_text.dart';

/// Who is being booked, at the top of the request and booking screens.
class ProviderIdentity extends StatelessWidget {
  const ProviderIdentity({required this.provider, super.key});

  final ServiceProvider provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        AppAvatar(image: provider.avatar, radius: 44.r),
        SizedBox(height: 8.h),
        Text(provider.name, style: theme.textTheme.titleMedium),
        SizedBox(height: 4.h),
        IconText(icon: AppAssets.iconLocationSmall, text: provider.address),
        SizedBox(height: 4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconText(
              icon: AppAssets.iconStar,
              iconColor: theme.colorScheme.secondary,
              text: provider.rating.toStringAsFixed(1),
            ),
            SizedBox(width: 24.w),
            Text(
              '${AppStrings.providerProjects} - ${provider.projectCount}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}
