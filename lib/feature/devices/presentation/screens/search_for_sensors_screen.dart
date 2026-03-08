import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/routing/app_router.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../logic/device/device_cubit.dart';


class SearchForSensorsScreen extends StatelessWidget {
  final DeviceCubit? deviceCubit;
  const SearchForSensorsScreen({super.key, this.deviceCubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
            child: Column(
              children: [
                const CustomAppBar(label: 'Searching for Sensors'),
                SizedBox(height: 110.h),
                Image.asset(AppImages.searchingForSensors),
                // Icon(Icons.circle, size: 160.w, color: Colors.white),
                SizedBox(height: 30.h),
                Text(
                  'Make sure bluetooth and wi-fi are enabled',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: Colors.white),
                ),
                SizedBox(height: 69.h),
                CustomButton(
                  isActive: false,
                  onPressed: () {
                    context.push(AppRouter.kConnecting,
                    );
                  },
                  child: Text(
                    'Connect',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
