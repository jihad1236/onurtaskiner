import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';

/// A small icon before one line of text.
class IconText extends StatelessWidget {
  const IconText({
    required this.icon,
    required this.text,
    this.iconColor,
    this.style,
    super.key,
  });

  final String icon;
  final String text;
  final Color? iconColor;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon, size: 16.r, color: iconColor),
        SizedBox(width: 4.w),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style ?? Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
