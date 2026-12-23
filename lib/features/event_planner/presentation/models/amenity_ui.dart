import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/amenity.dart';

extension AmenityUi on Amenity {
  String get label => switch (this) {
    Amenity.wifi => 'Wifi',
    Amenity.parking => 'Parking',
    Amenity.airConditioning => 'AC',
    Amenity.pool => 'Pool',
  };

  String get icon => switch (this) {
    Amenity.wifi => AppAssets.iconWifi,
    Amenity.parking => AppAssets.iconParking,
    Amenity.airConditioning => AppAssets.iconAirConditioning,
    Amenity.pool => AppAssets.iconPool,
  };
}
