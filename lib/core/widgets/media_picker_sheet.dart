import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

enum MediaPickerMode { photo, video, both }

typedef _Option = ({
  String label,
  IconData icon,
  ImageSource source,
  bool video,
});

const List<_Option> _options = [
  (
    label: 'Take photo',
    icon: Icons.photo_camera,
    source: ImageSource.camera,
    video: false,
  ),
  (
    label: 'Choose photo',
    icon: Icons.photo,
    source: ImageSource.gallery,
    video: false,
  ),
  (
    label: 'Record video',
    icon: Icons.videocam,
    source: ImageSource.camera,
    video: true,
  ),
  (
    label: 'Choose video',
    icon: Icons.video_library,
    source: ImageSource.gallery,
    video: true,
  ),
];

/// Asks for a source and returns the picked file, or `null` if cancelled.
Future<XFile?> pickMedia(
  BuildContext context, {
  MediaPickerMode mode = MediaPickerMode.both,
}) async {
  final choice = await showModalBottomSheet<_Option>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final option in _options)
            if (mode == MediaPickerMode.both ||
                option.video == (mode == MediaPickerMode.video))
              ListTile(
                leading: Icon(option.icon),
                title: Text(option.label),
                onTap: () => Navigator.pop(sheetContext, option),
              ),
        ],
      ),
    ),
  );
  if (choice == null) return null;

  final picker = ImagePicker();
  return choice.video
      ? picker.pickVideo(source: choice.source)
      : picker.pickImage(source: choice.source, imageQuality: 70);
}
