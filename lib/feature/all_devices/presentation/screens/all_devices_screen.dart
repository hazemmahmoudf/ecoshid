import 'package:flutter/material.dart';
import '../../../../core/widgets/main_layout.dart';
import 'widgets/all_devices_body.dart';

class AllDevicesScreen extends StatelessWidget {
  const AllDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 3,
      child: AllDevicesBody(),
    );
  }
}