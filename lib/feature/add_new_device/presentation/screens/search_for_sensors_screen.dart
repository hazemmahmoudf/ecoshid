import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/search_for_sensors_body.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/route_animations.dart';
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
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(slideFromBottomRightRoute(const DeviceNearbyScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const MainLayout(child: SearchForSensorsBody());
  }
}
