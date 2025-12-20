import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:flutter/material.dart';
import 'widgets/added_new_device_body.dart';

class AddedDeviceScreen extends StatelessWidget {
  const AddedDeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(child: AddedDeviceBody());
  }
}
