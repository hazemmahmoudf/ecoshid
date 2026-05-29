import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class NoDeviceWidget extends StatelessWidget {
  const NoDeviceWidget({super.key, required this.appBar});
  final Widget appBar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        appBar,
        Gap(45.h),
        Center(
          child: Column(
            children: [
              Image.asset(
                AppImages.homeNoDevice,
                height: 300.h,
                width: 300.w,
              ),
              Gap(24.h),
              Text(
                'No devices available',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Gap(24.h),
              CustomButton(
                onPressed: () {
                  context.push('${Routes.mainLayout}${Routes.addNewDevice}');
                },
                child: Text(
                  'Add New Device',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              Gap( 100.h),
            ],
          ),
        ),
      ],
    );
  }
}
