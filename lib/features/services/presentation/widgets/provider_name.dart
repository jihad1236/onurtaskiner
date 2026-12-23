import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/service_provider.dart';

/// Name with the verified seal.
class ProviderName extends StatelessWidget {
  const ProviderName({required this.provider, this.style, super.key});

  final ServiceProvider provider;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            provider.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style ?? Theme.of(context).textTheme.titleMedium,
          ),
        ),
        if (provider.isVerified) ...[
          SizedBox(width: 6.w),
          AppIcon(AppAssets.iconVerifiedSeal, size: 16.r, keepColors: true),
        ],
      ],
    );
  }
}
