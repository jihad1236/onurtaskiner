import 'package:flutter/material.dart';

import '../error/failure.dart';

/// Tells the user why an action failed. Does nothing when it did not.
void showFailure(BuildContext context, Failure? failure) {
  if (failure == null || !context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(failure.message)));
}
