import '../../domain/entities/booking_draft.dart';

abstract final class BookingDraftModel {
  static Map<String, Object?> toJson(BookingDraft draft) => {
    'venueId': draft.venueId,
    'eventName': draft.eventName,
    'plannerName': draft.plannerName,
    'date': draft.date.toIso8601String(),
    'startMinutes': draft.startMinutes,
    'endMinutes': draft.endMinutes,
    'guests': draft.guests,
    'eventType': draft.eventType,
    'decorations': {
      for (final entry in draft.decorations.entries)
        entry.key.name: entry.value,
    },
    'services': draft.services,
  };
}
