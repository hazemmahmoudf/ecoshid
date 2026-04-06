import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../feature/devices/logic/device/device_cubit.dart';
import '../constants/app_colors.dart';
import 'custom_button.dart';

class WidgetFailure extends StatelessWidget {
  const WidgetFailure({super.key, required this.appBar});
  final Widget appBar;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          appBar,
          Gap(100),
          Image.asset("assets/images/error.png", height: 200.h, width: 200.w),
          SizedBox(height: 24.h),
          Text(
            'Failed to load devices. Please try again.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: 50.h),
          CustomButton(
            onPressed: () {
              context.read<DeviceCubit>().getDevices();
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.refresh, color: AppColors.background2Color),
                SizedBox(width: 8.w),
                Text(
                  'Retry',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.background2Color,
                  ),
                ),
              ],
            ),
          ),
        ]);
  }
}
