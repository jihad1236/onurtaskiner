import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/compared_venues_provider.dart';
import '../widgets/comparison_table.dart';

class CompareScreen extends ConsumerWidget {
  const CompareScreen({
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venues = ref.watch(comparedVenuesProvider);

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.compare, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: venues.when(
        data: (value) => value.isEmpty
            ? const EmptyState(title: AppStrings.compareHint)
            : ComparisonTable(
                venues: value,
                onRemove: ref.read(compareSelectionProvider.notifier).remove,
              ),
        error: (error, _) => FailureView(
          message: (error as Failure).message,
          onRetry: () => ref.invalidate(comparedVenuesProvider),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
