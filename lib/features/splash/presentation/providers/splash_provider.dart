import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Completes when the app may leave the splash screen.
/// Put start-up work (session restore, remote config) here.
final splashProvider = FutureProvider.autoDispose<void>(
  (ref) => Future<void>.delayed(const Duration(seconds: 2)),
);
