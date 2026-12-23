import 'dart:io';

import 'package:flutter/material.dart';

/// A bundled picture, or a file the user picked on this device.
class AppImage extends StatelessWidget {
  const AppImage(this.path, {this.width, this.height, super.key});

  final String path;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext context, Object _, StackTrace? _) => Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
    );

    return path.startsWith('assets/')
        ? Image.asset(
            path,
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: fallback,
          )
        : Image.file(
            File(path),
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: fallback,
          );
  }
}
