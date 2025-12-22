// ignore_for_file: use_build_context_synchronously

import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double scale=0;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        scale = 1;
      });
    });

    Future.delayed(const Duration(seconds: 3), () {
      context.pushNamedAndRemoveUntil(

        AppRoutes.onboarding,
            (_) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedScale(scale: scale, duration: Duration(seconds: 1),
          child: Image.asset(AppImages.logo)),
        ],
      ))
    );
  }
}
