import 'package:ecoshid/feature/devices/presentation/widgets/device_details_body.dart';
import 'package:flutter/material.dart';

class DeviceDetailsScreen extends StatelessWidget {
  final String deviceId;
  const DeviceDetailsScreen({super.key, required this.deviceId});

  @override
  Widget build(BuildContext context) {
    return  DeviceDetailsBody(
      deviceId: deviceId,
    );
  }
}