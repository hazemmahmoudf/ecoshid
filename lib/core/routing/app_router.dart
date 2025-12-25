import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/otp/otp_cubit.dart';
import 'package:ecoshid/feature/profile/presentation/screens/edit_profile_screen.dart';
import 'package:ecoshid/feature/profile/presentation/screens/profile_screen.dart';
import 'package:ecoshid/feature/notification/presentation/ui/notification_screen.dart';
import 'package:ecoshid/feature/reports/presentation/ui/reports_screen.dart';
import 'package:ecoshid/feature/plan/presentation/screens/monthly_plan_screen.dart';
import 'package:ecoshid/feature/plan/presentation/screens/plan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Auth imports
import 'package:ecoshid/feature/auth/presentation/cubit/login/login_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/register/register_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/cubit/new_password/new_password_cubit.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/login_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/register_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/forgot_password_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/otp_verification_screen.dart';
import 'package:ecoshid/feature/auth/presentation/ui/screens/success_screen.dart';

// Onboarding
import 'package:ecoshid/feature/onboarding/presentation/cubit/onboard_cubit.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/onboarding_screen.dart';

// Devices & Home
import 'package:ecoshid/feature/add_new_device/presentation/screens/add_new_device_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/added_device_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/device_nearby_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/search_for_sensors_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/connecting_screen.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/all_devices_screen.dart';
import 'package:ecoshid/feature/device_details/presentation/screens/device_details_screen.dart';
import 'package:ecoshid/feature/home/presentation/screens/home_screen.dart';

// Splash
import 'package:ecoshid/feature/splash/presentation/ui/splash_screen.dart';

import '../../feature/auth/presentation/ui/screens/create_new_password_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
      // Splash & Onboarding
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.onboarding:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 900),
          reverseTransitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => BlocProvider(
            create: (context) => OnboardCubit(),
            child: OnboardingScreen(),
          ),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );

      // Auth Screens
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => LoginCubit(),
            child: LoginScreen(),
          ),
        );
      case AppRoutes.register:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => RegisterCubit(),
            child: RegisterScreen(),
          ),
        );
      case AppRoutes.forgot:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case AppRoutes.otp:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OtpCubit(),
            child: OtpVerificationScreen(),
          ),
        );
      case AppRoutes.success:
        return MaterialPageRoute(builder: (_) => SuccessScreen());
      case AppRoutes.newPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => NewPasswordCubit(),
            child: CreateNewPasswordScreen(),
          ),
        );

      // Home & Devices
      case AppRoutes.home:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => HomeScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );

      case AppRoutes.allDevices:
        return MaterialPageRoute(builder: (_) => const AllDevicesScreen());
      case AppRoutes.addNewDevice:
        return MaterialPageRoute(builder: (_) => const AddNewDeviceScreen());
      case AppRoutes.deviceDetails:
        return MaterialPageRoute(builder: (_) => const DeviceDetailsScreen());
      case AppRoutes.searchForSensors:
        return MaterialPageRoute(
          builder: (_) => const SearchForSensorsScreen(),
        );
      case AppRoutes.deviceNearby:
        return MaterialPageRoute(builder: (_) => const DeviceNearbyScreen());
      case AppRoutes.connecting:
        return MaterialPageRoute(builder: (_) => const ConnectingScreen());
      case AppRoutes.addedDevice:
        return MaterialPageRoute(builder: (_) => const AddedDeviceScreen());
      case AppRoutes.reports:
        return MaterialPageRoute(builder: (_) => const ReportsScreen());
      case AppRoutes.plan:
        return MaterialPageRoute(builder: (_) => const PlanScreen());
      case AppRoutes.monthlyPlan:
        return MaterialPageRoute(builder: (_) => const MonthlyPlanScreen());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case AppRoutes.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case AppRoutes.notification:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
