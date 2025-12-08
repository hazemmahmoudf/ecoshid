import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/new_password/new_password_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/create_new_password_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/forgot_password_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/otp_verification_screen.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/login/login_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/success_screen.dart';
import 'package:ecoshid/feature/onboarding/presentation/cubit/onboard_cubit.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../feature/auth/presentation/cubit/register/register_cubit.dart';
import '../../feature/auth/presentation/ui/screens/login_screen.dart';
import '../../feature/auth/presentation/ui/screens/register_screen.dart';
import '../../feature/splash/presentation/ui/splash_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => OnboardCubit(),
              child: OnboardingScreen(),
            ));
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => LoginCubit(),
              child: LoginScreen(),
            ));
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => RegisterCubit(),
              child: RegisterScreen(),
            ));
      case AppRoutes.forgot:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case AppRoutes.otp:
        return MaterialPageRoute(builder: (_) => OtpVerificationScreen());
        case AppRoutes.success:
        return MaterialPageRoute(builder: (_) => SuccessScreen());
      case AppRoutes.newPassword:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => NewPasswordCubit(),
              child: CreateNewPasswordScreen(),
            ));

      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
