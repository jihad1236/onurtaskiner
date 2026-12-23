import 'package:flutter/material.dart';

import '../../../../core/error/failure.dart';

/// Shows the message of a failed request.
void showFailure(BuildContext context, Object? error) {
  if (error case final Failure failure) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(failure.message)));
  }
}
