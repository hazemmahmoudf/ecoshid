import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:flutter/material.dart';
import 'widgets/add_new_device_body.dart';

class AddNewDeviceScreen extends StatelessWidget {
  const AddNewDeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(child: AddNewDeviceBody());
  }
}
