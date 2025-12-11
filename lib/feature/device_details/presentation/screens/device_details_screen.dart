import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/device_details/presentation/screens/widgets/device_details_body.dart';
import 'package:flutter/material.dart';

class DeviceDetailsScreen extends StatelessWidget {
  const DeviceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(child: DeviceDetailsBody(),);
  }
}