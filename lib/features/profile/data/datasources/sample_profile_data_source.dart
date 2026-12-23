import '../../../../core/constants/app_assets.dart';
import 'profile_data_source.dart';

/// In-memory account until the API exists.
class SampleProfileDataSource implements ProfileDataSource {
  Json _profile = {
    'firstName': 'Nurul',
    'lastName': 'Hasan',
    'email': 'abcdefg@gmail.com',
    'country': 'Bangladesh',
    'city': 'Savar',
    'image': AppAssets.profilePhoto,
  };

  @override
  Future<Json> fetchProfile() async => {..._profile};

  @override
  Future<void> updateProfile(Json profile) async => _profile = {...profile};

  @override
  Future<Json> fetchPaymentSummary() async => {
    'totalRevenue': 1500,
    'trendPercent': 12.5,
    'thisMonth': 4000,
    'withdrawable': 3000,
    'transactions': [
      for (var i = 0; i < 5; i++)
        <String, Object?>{
          'id': '${5621456325542 + i}',
          'title': 'Cash - in',
          'source': 'From Visa Card',
          'amount': 100,
          'date': DateTime(2025, 9, 17, 10, 30).toIso8601String(),
        },
    ],
  };
}
