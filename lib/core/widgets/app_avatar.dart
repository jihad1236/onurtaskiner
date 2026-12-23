import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import 'app_icon.dart';

/// Round picture of a person, with a placeholder when there is none.
class AppAvatar extends StatelessWidget {
  const AppAvatar({this.image, this.radius = 24, super.key});

  /// Asset path.
  final String? image;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      backgroundImage: image == null ? null : AssetImage(image!),
      child: image == null
          ? AppIcon(AppAssets.iconAccount, size: radius)
          : null,
    );
  }
}
