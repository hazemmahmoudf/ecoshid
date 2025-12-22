import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class AddedDeviceBody extends StatelessWidget {
  const AddedDeviceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //add laoding animation here
            Lottie.asset('assets/lottie/Checked.json', width: 180, height: 180),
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
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.allDevices,
                  (route) => false,
                );
              },                child: Text(
                  'Go to device',
                  style: AppTheme.darkTheme.textTheme.labelLarge,
                ),
              ),
            ),
            CustomButton(
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.addNewDevice,
                  (route) => false,
                );
              },
              isActive: false,
              color: AppColors.lineColor,
              height: 56,
              child: Text(
                'Add anothet device',
                style: AppTheme.darkTheme.textTheme.labelMedium,
              ),
            ),
            SizedBox(height: 200.h),
          ],
        ),
      ),
    );
  }
}
