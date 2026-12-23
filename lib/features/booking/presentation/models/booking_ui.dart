import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../event_planner/domain/entities/amenity.dart';
import '../../domain/entities/booking_status.dart';
import '../../domain/entities/decoration_category.dart';
import '../../domain/entities/payment_brand.dart';

extension BookingStatusUi on BookingStatus {
  String get label => switch (this) {
    BookingStatus.pending => AppStrings.timelinePending,
    BookingStatus.confirmed => AppStrings.confirmed,
    BookingStatus.completed => AppStrings.timelineCompleted,
  };

  Color get color => switch (this) {
    BookingStatus.confirmed => AppColors.success,
    BookingStatus.pending || BookingStatus.completed => AppColors.secondary,
  };

  /// Steps of the booking timeline already done.
  int get timelineSteps => switch (this) {
    BookingStatus.pending => 2,
    BookingStatus.confirmed => 3,
    BookingStatus.completed => 4,
  };
}

extension DecorationCategoryUi on DecorationCategory {
  String get label => switch (this) {
    DecorationCategory.tableShape => AppStrings.tableShape,
    DecorationCategory.seatingStyle => AppStrings.seatingStyle,
    DecorationCategory.lightingStyle => AppStrings.lightingStyle,
    DecorationCategory.flowerColor => AppStrings.flowerColor,
    DecorationCategory.flowerType => AppStrings.flowerType,
    DecorationCategory.fragrance => AppStrings.fragrance,
    DecorationCategory.tableclothColor => AppStrings.tableclothColor,
    DecorationCategory.stageDecor => AppStrings.stageDecor,
  };
}

extension PaymentBrandUi on PaymentBrand {
  String get label => switch (this) {
    PaymentBrand.mastercard => 'Master Card',
    PaymentBrand.debit => 'Debit Card',
    PaymentBrand.visa => 'Visa',
    PaymentBrand.paypal => 'Paypal',
    PaymentBrand.klarna => 'Klarna',
  };

  String get logo => switch (this) {
    PaymentBrand.mastercard => AppAssets.payMastercard,
    PaymentBrand.debit => AppAssets.payDebit,
    PaymentBrand.visa => AppAssets.payVisa,
    PaymentBrand.paypal => AppAssets.payPaypal,
    PaymentBrand.klarna => AppAssets.payKlarna,
  };
}

extension BookingAmenityUi on Amenity {
  String get bookingLabel => switch (this) {
    Amenity.wifi => 'Wifi',
    Amenity.parking => 'Parking',
    Amenity.airConditioning => 'AC',
    Amenity.pool => 'Pool',
  };

  String get bookingIcon => switch (this) {
    Amenity.wifi => AppAssets.iconWifi,
    Amenity.parking => AppAssets.iconParking,
    Amenity.airConditioning => AppAssets.iconAirConditioning,
    Amenity.pool => AppAssets.iconPool,
  };
}

/// `$8000`, as the design writes amounts.
String money(int dollars) => '\$$dollars';

String formatDay(DateTime date) => Formatters.date(date, pattern: 'dd/MM/yyyy');

/// Minutes after midnight as `10:00 am`.
String formatTime(int minutes) => Formatters.date(
  DateTime(2000, 1, 1, minutes ~/ 60, minutes % 60),
  pattern: 'h:mm a',
).toLowerCase();
