import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/add_new_device_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/added_device_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/device_nearby_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/search_for_sensors_screen.dart';
import 'package:ecoshid/feature/all_devices/presentation/screens/all_devices_screen.dart';
import 'package:ecoshid/feature/device_details/presentation/screens/device_details_screen.dart';
import 'package:ecoshid/feature/home/presentation/screens/home_screen.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';
import '../../feature/add_new_device/presentation/screens/connecting_screen.dart';
import '../../feature/splash/presentation/ui/splash_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerate(RouteSettings settings){
    switch(settings.name){
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.allDevices:
        return MaterialPageRoute(builder: (_) => const AllDevicesScreen());
      case AppRoutes.addNewDevice:
        return MaterialPageRoute(builder: (_) => const AddNewDeviceScreen());
      case AppRoutes.deviceDetails:
        return MaterialPageRoute(builder: (_) => const DeviceDetailsScreen());
      case AppRoutes.searchForSensors:
        return MaterialPageRoute(builder: (_) => const SearchForSensorsScreen()); 
      case AppRoutes.deviceNearby:
        return MaterialPageRoute(builder: (_) => const DeviceNearbyScreen());  
      case AppRoutes.connecting:
        return MaterialPageRoute(builder: (_) => const ConnectingScreen());  
      case AppRoutes.addedDevice:
        return MaterialPageRoute(builder: (_) => const AddedDeviceScreen());  
        default:
      return MaterialPageRoute(builder: (_) => const SplashScreen());
  }
  }
}
