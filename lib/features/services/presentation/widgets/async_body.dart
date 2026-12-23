import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/widgets/failure_view.dart';

/// Loading, failure and data states of one request.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({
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
      skipLoadingOnReload: true,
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
