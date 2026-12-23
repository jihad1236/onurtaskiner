import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/search_overview.dart';
import 'event_planner_providers.dart';

final searchControllerProvider =
    AsyncNotifierProvider.autoDispose<SearchOverviewController, SearchOverview>(
      SearchOverviewController.new,
    );

class SearchOverviewController extends AsyncNotifier<SearchOverview> {
  @override
  Future<SearchOverview> build() async {
    return switch (await ref.watch(getSearchOverviewProvider)()) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  Future<void> clearRecent() async {
    final current = state.value;
    if (current == null) return;

    final result = await ref.read(clearRecentSearchesProvider)();
    if (!ref.mounted) return;

    if (result is Ok) {
      state = AsyncData(
        SearchOverview(
          recentSearches: const [],
          recentlyViewed: current.recentlyViewed,
        ),
      );
    }
  }
}
