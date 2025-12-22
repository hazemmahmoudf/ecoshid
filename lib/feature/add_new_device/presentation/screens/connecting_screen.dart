import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/added_device_screen.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/connecting_body.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/route_animations.dart';

class ConnectingScreen extends StatefulWidget {
  const ConnectingScreen({super.key});

  @override
  State<ConnectingScreen> createState() => _ConnectingScreenState();
}

class _ConnectingScreenState extends State<ConnectingScreen> {

 @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(slideFromBottomRightRoute(AddedDeviceScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: ConnectingBody(),
    );
  }
}