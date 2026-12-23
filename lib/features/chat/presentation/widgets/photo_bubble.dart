import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';

class PhotoBubble extends StatelessWidget {
  const PhotoBubble({this.image, super.key});

  final String? image;

  @override
  Widget build(BuildContext context) {
    final image = this.image;

    return Semantics(
      label: AppStrings.photoMessage,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: SizedBox.square(
          dimension: 160.r,
          child: image == null
              ? ColoredBox(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: const Icon(Icons.image_outlined),
                )
              : Image.asset(image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
