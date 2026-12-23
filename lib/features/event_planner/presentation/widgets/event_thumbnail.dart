import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';

class EventThumbnail extends StatelessWidget {
  const EventThumbnail({required this.image, this.size = 40, super.key});

  final String image;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        image,
        width: size.r,
        height: size.r,
        fit: BoxFit.cover,
      ),
    );
  }
}
