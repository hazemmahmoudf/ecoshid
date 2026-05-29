import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ConnectingScreen extends StatefulWidget {
  const ConnectingScreen({super.key});

  @override
  State<ConnectingScreen> createState() => _ConnectingScreenState();
}

class _ConnectingScreenState extends State<ConnectingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.pushReplacement('${Routes.mainLayout}${Routes.addedDevice}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const CustomAppBar(label: 'Connecting'),
                  SizedBox(height: 170.h),
                  Image.asset(AppImages.connecting),
                  SizedBox(height: 16.h),
                  Text(
                    'Please wait while we connect your device',
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
