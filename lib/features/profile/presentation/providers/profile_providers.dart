import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../data/datasources/sample_profile_data_source.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/payment_summary.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/get_payment_summary.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/save_profile.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepositoryImpl(SampleProfileDataSource()),
);

final getProfileProvider = Provider(
  (ref) => GetProfile(ref.watch(profileRepositoryProvider)),
);

final saveProfileProvider = Provider(
  (ref) => SaveProfile(ref.watch(profileRepositoryProvider)),
);

final getPaymentSummaryProvider = Provider(
  (ref) => GetPaymentSummary(ref.watch(profileRepositoryProvider)),
);

final userProfileProvider = FutureProvider.autoDispose<UserProfile>(
  (ref) async => (await ref.watch(getProfileProvider)()).orThrow,
);

final paymentSummaryProvider = FutureProvider.autoDispose<PaymentSummary>(
  (ref) async => (await ref.watch(getPaymentSummaryProvider)()).orThrow,
);
