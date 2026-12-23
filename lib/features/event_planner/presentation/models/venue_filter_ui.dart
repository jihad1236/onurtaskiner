import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/venue_filter.dart';

/// Choices for the location drop-downs until the API lists them.
const filterCities = ['New York', 'Clearwater', 'Aspen'];
const filterAreas = ['Downtown', 'Suburbs', 'Riverside'];

extension VenueTypeUi on VenueType {
  String get label => switch (this) {
    VenueType.birthday => AppStrings.venueTypeBirthday,
    VenueType.wedding => AppStrings.venueTypeWedding,
    VenueType.conference => AppStrings.venueTypeConference,
  };
}

extension BookingTypeUi on BookingType {
  String get label => switch (this) {
    BookingType.instant => AppStrings.instantBooking,
    BookingType.request => AppStrings.requestBooking,
  };
}
