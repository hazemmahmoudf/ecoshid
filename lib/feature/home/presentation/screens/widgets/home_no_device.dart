import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';

class HomeNoDevice extends StatelessWidget {
  const HomeNoDevice({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(
            'assets/images/home_no_device.png',
            height: 300.h,
            width: 300.w,
          ),
          SizedBox(height: 24.h),
          Text(
            'No devices available',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 24.h),
          CustomButton(
            onPressed: () {
              context.go(AppRouter.kAddNewDevice);
            },
            child: Text(
              'Add New Device',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        ],
      ),
    );
  }
}
