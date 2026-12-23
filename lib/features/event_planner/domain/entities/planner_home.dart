import 'event_service.dart';
import 'planned_event.dart';
import 'venue.dart';

/// Everything the planner home screen shows.
class PlannerHome {
  const PlannerHome({
    required this.featured,
    required this.upcoming,
    required this.nearby,
    required this.services,
    this.nextEvent,
  });

  final PlannedEvent? nextEvent;
  final List<Venue> featured;
  final List<PlannedEvent> upcoming;
  final List<Venue> nearby;
  final List<EventService> services;
}
