import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../data/datasources/sample_verification_data_source.dart';
import '../../data/repositories/verification_repository_impl.dart';
import '../../domain/repositories/verification_repository.dart';
import '../../domain/usecases/activate_verification.dart';
import '../../domain/usecases/get_verification_status.dart';
import '../../domain/usecases/submit_verification.dart';

final verificationRepositoryProvider = Provider<VerificationRepository>(
  (ref) => VerificationRepositoryImpl(SampleVerificationDataSource()),
);

final submitVerificationProvider = Provider(
  (ref) => SubmitVerification(ref.watch(verificationRepositoryProvider)),
);

final activateVerificationProvider = Provider(
  (ref) => ActivateVerification(ref.watch(verificationRepositoryProvider)),
);

final isVerifiedProvider = FutureProvider<bool>(
  (ref) async => (await GetVerificationStatus(
    ref.watch(verificationRepositoryProvider),
  )()).orThrow,
);
