import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SearchForSensorsScreen extends StatelessWidget {
  const SearchForSensorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 0, right: 16, left: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const CustomAppBar(label: 'Searching for Sensors'),
                  SizedBox(height: 50.h),
                  Lottie.asset(AppImages.searchSensor, width: 300.w, height: 300.h),
              
                  SizedBox(height: 30.h),
                  Text(
                    'Make sure bluetooth and wi-fi are enabled',
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 69.h),
                  CustomButton(
                    isActive: true,
                    onPressed: () {
                      context.push('${Routes.mainLayout}${Routes.connecting}');
                    },
                    child: Text('Connect', style: Theme.of(context).textTheme.labelLarge),
                  ),
                  Gap(20),
                  CustomButton(
                    isActive: false,
                    onPressed: () {
                      context.go(Routes.mainLayout, extra: {'initialIndex': 3});
                    },
                    child: Text('Cansel', style: Theme.of(context).textTheme.labelLarge),
                  ),
                  Gap(50.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
