import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/connecting_body.dart';
import 'package:flutter/material.dart';

class ConnectingScreen extends StatelessWidget {
  const ConnectingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: ConnectingBody(),
    );
  }
}