import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_images.dart' show AppImages;
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/navigator_extentions.dart';

class AddedDeviceBody extends StatelessWidget {
  const AddedDeviceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(right: 16,left: 16),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.checkMarkSuccess),
                    Text(
                      'Device Added Successfully!',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Your device is now ready to use',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 28.h),
                      child: CustomButton(
                        onPressed: () {
                          context.pushNamedAndRemoveUntil(
                            AppRoutes.allDevices,
                                (route) => false,
                          );
                        },                child: Text(
                        'Go to device',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      ),
                    ),
                    CustomButton(
                      onPressed: () {
                        context.pushNamedAndRemoveUntil(
                          AppRoutes.addNewDevice,
                              (route) => false,
                        );
                      },
                      isActive: false,
                      color: AppColors.lineColor,
                      height: 56,
                      child: Text(
                        'Add another device',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    SizedBox(height: 200.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}