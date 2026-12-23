import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/payment_summary.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_data_source.dart';
import '../models/payment_transaction_model.dart';
import '../models/user_profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._source);

  final ProfileDataSource _source;

  @override
  Future<Result<UserProfile>> getProfile() => guard(
    'Loading the profile',
    () async => UserProfileModel.fromJson(await _source.fetchProfile()),
  );

  @override
  Future<Result<void>> saveProfile(UserProfile profile) => guard(
    'Saving the profile',
    () => _source.updateProfile(UserProfileModel.toJson(profile)),
  );

  @override
  Future<Result<PaymentSummary>> getPaymentSummary() =>
      guard('Loading payments', () async {
        final json = await _source.fetchPaymentSummary();
        double number(String key) => (json[key]! as num).toDouble();

        return PaymentSummary(
          totalRevenue: number('totalRevenue'),
          trendPercent: number('trendPercent'),
          thisMonth: number('thisMonth'),
          withdrawable: number('withdrawable'),
          transactions: [
            for (final item in json['transactions']! as List<Object?>)
              PaymentTransactionModel.fromJson(item! as Json),
          ],
        );
      });
}
