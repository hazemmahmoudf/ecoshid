import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/search_for_sensors_body.dart';
import 'package:flutter/material.dart';
import 'device_nearby_screen.dart';

class SearchForSensorsScreen extends StatefulWidget {
  const SearchForSensorsScreen({super.key});

  @override
  State<SearchForSensorsScreen> createState() => _SearchForSensorsScreenState();
}

class _SearchForSensorsScreenState extends State<SearchForSensorsScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(_slideFromBottomRightRoute());
    });
  }

  // animated route function
  Route _slideFromBottomRightRoute() {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 450),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const DeviceNearbyScreen();
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideTween = Tween<Offset>(
          begin: const Offset(1.0, 1.0), // bottom-right corner
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        final fadeTween = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut));

        return SlideTransition(
          position: animation.drive(slideTween),
          child: FadeTransition(
            opacity: animation.drive(fadeTween),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const MainLayout(child: SearchForSensorsBody());
  }
}
