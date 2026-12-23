import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/error/failure.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/event_planner/data/datasources/event_planner_data_source.dart';
import 'package:flutter_tamplate/features/event_planner/data/datasources/sample_event_planner_data_source.dart';
import 'package:flutter_tamplate/features/event_planner/data/repositories/event_planner_repository_impl.dart';
import 'package:flutter_tamplate/features/event_planner/domain/entities/planner_home.dart';
import 'package:flutter_tamplate/features/event_planner/domain/entities/venue_details.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/providers/search_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSource extends Mock implements EventPlannerDataSource {}

void main() {
  final repository = EventPlannerRepositoryImpl(SampleEventPlannerDataSource());

  test('the sample home parses into entities', () async {
    final result = await repository.getHome();

    final home = (result as Ok<PlannerHome>).value;
    expect(home.upcoming, hasLength(3));
    expect(home.featured, isNotEmpty);
    expect(home.nextEvent, isNotNull);
  });

  test('every venue on home has details', () async {
    final home = (await repository.getHome() as Ok<PlannerHome>).value;

    for (final venue in [...home.featured, ...home.nearby]) {
      expect(
        await repository.getVenueDetails(venue.id),
        isA<Ok<VenueDetails>>(),
      );
    }
  });

  test('a broken payload becomes a failure', () async {
    final source = _MockSource();
    when(source.fetchHome).thenAnswer((_) async => {'featured': 'oops'});

    final result = await EventPlannerRepositoryImpl(source).getHome();

    expect((result as Err<PlannerHome>).failure, isA<UnexpectedFailure>());
  });

  test('clearing recent searches keeps recently viewed', () async {
    final ref = ProviderContainer.test();
    ref.listen(searchControllerProvider, (_, _) {});
    await ref.read(searchControllerProvider.future);

    await ref.read(searchControllerProvider.notifier).clearRecent();

    final overview = ref.read(searchControllerProvider).value!;
    expect(overview.recentSearches, isEmpty);
    expect(overview.recentlyViewed, isNotEmpty);
  });
}
