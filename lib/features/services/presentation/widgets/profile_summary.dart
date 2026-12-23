import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/service_provider.dart';
import 'icon_text.dart';
import 'provider_name.dart';

/// Name, city, profession and the Message and Hire buttons.
class ProfileSummary extends StatelessWidget {
  const ProfileSummary({
    required this.provider,
    required this.onMessage,
    required this.onHire,
    super.key,
  });

  final ServiceProvider provider;
  final VoidCallback onMessage;
  final VoidCallback onHire;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Column(
      children: [
        ProviderName(provider: provider, style: theme.textTheme.titleLarge),
        SizedBox(height: 8.h),
        IconText(
          icon: AppAssets.iconLocation,
          iconColor: gold,
          text: provider.city,
          style: theme.textTheme.bodyMedium,
        ),
        SizedBox(height: 8.h),
        IconText(
          icon: AppAssets.iconAperture,
          iconColor: gold,
          text: provider.profession,
          style: theme.textTheme.bodyMedium,
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: onMessage,
              style: FilledButton.styleFrom(
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: gold,
              ),
              icon: const AppIcon(AppAssets.iconChat, size: 18),
              label: const Text(AppStrings.providerMessage),
            ),
            SizedBox(width: 12.w),
            FilledButton.icon(
              onPressed: onHire,
              style: FilledButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: theme.colorScheme.onSecondary,
              ),
              icon: const AppIcon(AppAssets.iconHandshake, size: 18),
              label: const Text(AppStrings.providerHire),
            ),
          ],
        ),
      ],
    );
  }
}
