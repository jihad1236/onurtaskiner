import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An SVG icon that follows the surrounding [IconTheme], like [Icon] does.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    this.size,
    this.color,
    this.keepColors = false,
    super.key,
  });

  final String asset;
  final double? size;
  final Color? color;

  /// For artwork with more than one colour, which must not be tinted.
  final bool keepColors;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final side = size ?? theme.size ?? 24;
    final tint = color ?? theme.color;

    // SizedBox keeps the icon square inside buttons and input decorations.
    return SizedBox.square(
      dimension: side,
      child: Center(
        child: SvgPicture.asset(
          asset,
          width: side,
          height: side,
          colorFilter: keepColors || tint == null
              ? null
              : ColorFilter.mode(tint, BlendMode.srcIn),
        ),
      ),
    );
  }
}
