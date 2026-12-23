import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/resend_otp.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/sign_up.dart';
import '../../domain/usecases/verify_otp.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    AuthRemoteDataSource(ref.watch(apiClientProvider)),
    ref.watch(tokenStorageProvider),
  ),
);

final loginUseCaseProvider = Provider(
  (ref) => Login(ref.watch(authRepositoryProvider)),
);

final logoutUseCaseProvider = Provider(
  (ref) => Logout(ref.watch(authRepositoryProvider)),
);

final signUpUseCaseProvider = Provider(
  (ref) => SignUp(ref.watch(authRepositoryProvider)),
);

final verifyOtpUseCaseProvider = Provider(
  (ref) => VerifyOtp(ref.watch(authRepositoryProvider)),
);

final resendOtpUseCaseProvider = Provider(
  (ref) => ResendOtp(ref.watch(authRepositoryProvider)),
);

final requestPasswordResetUseCaseProvider = Provider(
  (ref) => RequestPasswordReset(ref.watch(authRepositoryProvider)),
);

final resetPasswordUseCaseProvider = Provider(
  (ref) => ResetPassword(ref.watch(authRepositoryProvider)),
);
