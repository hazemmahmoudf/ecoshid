import 'package:ecoshid/feature/devices/presentation/screens/added_device_screen.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/route_animations.dart';
import '../widgets/connecting_body.dart';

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
      ).pushReplacement(slideFromBottomRightRoute(const AddedDeviceScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const ConnectingBody();
  }
}