import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/feature/auth/login/presentation/cubit/login_cubit.dart';
import 'package:ecoshid/feature/auth/register/presentation/cubit/register_cubit.dart';
import 'package:ecoshid/feature/onboarding/presentation/cubit/onboard_cubit.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../feature/auth/login/presentation/ui/login_screen.dart';
import '../../feature/auth/register/presentation/ui/register_screen.dart';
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

      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
