import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/change_password_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/onboarding/presentation/providers/onboarding_providers.dart';
import 'app_routes.dart';
import 'back.dart';

typedef _ResetCode = ({String recipient, String code});

/// The recipient and code travel in `extra` to keep them out of URLs.
GoRoute authRoute(Ref ref) => GoRoute(
  path: AppRoutes.login,
  builder: (context, state) {
    // Without a saved profile this is a step of onboarding, not a return visit.
    final isOnboarding = ref.read(savedProfileProvider) == null;
    final next = isOnboarding ? AppRoutes.profileSetup : AppRoutes.home;

    return LoginScreen(
      onLoggedIn: () => context.go(next),
      onSkip: isOnboarding ? () => context.go(next) : null,
      onSignUp: () => context.push(AppRoutes.signUp),
      onForgotPassword: () => context.push(AppRoutes.forgotPassword),
      onBack: context.canPop() ? context.pop : null,
    );
  },
  routes: [
    GoRoute(
      path: 'sign-up',
      builder: (context, state) => SignUpScreen(
        onBack: () => context.back(AppRoutes.login),
        onSignedUp: (phone) => context.push(AppRoutes.signUpOtp, extra: phone),
      ),
      routes: [
        GoRoute(
          path: 'otp',
          redirect: (context, state) =>
              state.extra is String ? null : AppRoutes.signUp,
          builder: (context, state) => OtpScreen(
            recipient: state.extra! as String,
            onVerified: (_) => context.go(AppRoutes.login),
            onBack: () => context.back(AppRoutes.signUp),
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'forgot',
      builder: (context, state) => ForgotPasswordScreen(
        onBack: () => context.back(AppRoutes.login),
        onCodeSent: (recipient) =>
            context.push(AppRoutes.resetOtp, extra: recipient),
      ),
      routes: [
        GoRoute(
          path: 'otp',
          redirect: (context, state) =>
              state.extra is String ? null : AppRoutes.forgotPassword,
          builder: (context, state) {
            final recipient = state.extra! as String;
            return OtpScreen(
              recipient: recipient,
              onVerified: (code) => context.push(
                AppRoutes.newPassword,
                extra: (recipient: recipient, code: code),
              ),
              onBack: () => context.back(AppRoutes.forgotPassword),
            );
          },
        ),
        GoRoute(
          path: 'new-password',
          redirect: (context, state) =>
              state.extra is _ResetCode ? null : AppRoutes.forgotPassword,
          builder: (context, state) {
            final reset = state.extra! as _ResetCode;
            return ChangePasswordScreen(
              recipient: reset.recipient,
              code: reset.code,
              onBack: () => context.back(AppRoutes.forgotPassword),
              onChanged: () => context.go(AppRoutes.login),
            );
          },
        ),
      ],
    ),
  ],
);
