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
import '../di/injection.dart';

class AppRouter {
  // Fade ناعم وطويل للشاشات الأولية (onboarding & auth)
  static Route<dynamic> _introFadeRoute(Widget screen) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 900),
      reverseTransitionDuration: const Duration(milliseconds: 600),
      pageBuilder: (_, _, _) => screen,
      transitionsBuilder: (_, animation, _, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
    );
  }

  // انتقال سريع وخفيف للشاشات الداخلية (home وكل حاجة بعده)
  static Route<dynamic> _appRoute(Widget screen) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),  // أسرع
      reverseTransitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => screen,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        // Slide خفيف من اليمين + Fade بسيط (أحلى إحساس في التطبيقات)
        const begin = Offset(0.1, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
    // الشاشات الأولية → fade ناعم طويل
      case AppRoutes.splash:
        return _introFadeRoute(const SplashScreen());

      case AppRoutes.onboarding:
        return _introFadeRoute(
          BlocProvider(create: (context) => sl<OnboardCubit>(), child: const OnboardingScreen()),
        );

    // Auth screens → fade ناعم (لأنها لسة جزء من التجربة الأولى)
      case AppRoutes.login:
        return _introFadeRoute(
          BlocProvider(create: (context) => sl<LoginCubit>(), child: const LoginScreen()),
        );

      case AppRoutes.register:
        return _introFadeRoute(
          BlocProvider(create: (context) => sl<RegisterCubit>(), child: const RegisterScreen()),
        );

      case AppRoutes.forgot:
        return _introFadeRoute(const ForgotPasswordScreen());

      case AppRoutes.otp:
        return _introFadeRoute(
          BlocProvider(create: (context) => sl<OtpCubit>(), child: const OtpVerificationScreen()),
        );

      case AppRoutes.success:
        return _introFadeRoute(const SuccessScreen());

      case AppRoutes.newPassword:
        return _introFadeRoute(
          BlocProvider(create: (context) => sl<NewPasswordCubit>(), child: const CreateNewPasswordScreen()),
        );

    // كل الشاشات الداخلية → انتقال سريع وخفيف (أحلى إحساس)
      case AppRoutes.home:
      case AppRoutes.allDevices:
      case AppRoutes.addNewDevice:
      case AppRoutes.deviceDetails:
      case AppRoutes.searchForSensors:
      case AppRoutes.deviceNearby:
      case AppRoutes.connecting:
      case AppRoutes.addedDevice:
      case AppRoutes.reports:
      case AppRoutes.plan:
      case AppRoutes.monthlyPlan:
      case AppRoutes.profile:
      case AppRoutes.editProfile:
      case AppRoutes.notification:
        return _appRoute(_getScreen(settings.name!));  // هتعمل دالة صغيرة تحت

      default:
        return _appRoute(const HomeScreen());
    }
  }

  // دالة مساعدة عشان نرجع الشاشة الصح حسب الـ name
  static Widget _getScreen(String routeName) {
    switch (routeName) {
      case AppRoutes.home:
        return const HomeScreen();
      case AppRoutes.allDevices:
        return const AllDevicesScreen();
      case AppRoutes.addNewDevice:
        return const AddNewDeviceScreen();
      case AppRoutes.deviceDetails:
        return const DeviceDetailsScreen();
      case AppRoutes.searchForSensors:
        return const SearchForSensorsScreen();
      case AppRoutes.deviceNearby:
        return const DeviceNearbyScreen();
      case AppRoutes.connecting:
        return const ConnectingScreen();
      case AppRoutes.addedDevice:
        return const AddedDeviceScreen();
      case AppRoutes.reports:
        return const ReportsScreen();
      case AppRoutes.plan:
        return const PlanScreen();
      case AppRoutes.monthlyPlan:
        return const MonthlyPlanScreen();
      case AppRoutes.profile:
        return const ProfileScreen();
      case AppRoutes.editProfile:
        return const EditProfileScreen();
      case AppRoutes.notification:
        return const NotificationScreen();
      default:
        return const HomeScreen();
    }
  }
}