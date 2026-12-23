import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../error/failure.dart';
import 'failure_view.dart';

/// Shows a loaded value, or the spinner and retry states around it.
class LoadableView<T> extends StatelessWidget {
  const LoadableView({
    required this.value,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T) builder;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: builder,
      error: (error, _) => FailureView(
        message: error is Failure
            ? error.message
            : const UnexpectedFailure().message,
        onRetry: onRetry,
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
