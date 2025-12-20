import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/device_nearby_body.dart';
import 'package:flutter/material.dart';

class DeviceNearbyScreen extends StatelessWidget {
  const DeviceNearbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      child: DeviceNearbyBody(),
    );
  }
}