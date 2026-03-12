import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../feature/devices/logic/device/device_cubit.dart';
import '../routing/app_router.dart';

class NoDeviceWidget extends StatelessWidget {
  const NoDeviceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Gap(100),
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
              context.push(
                AppRouter.kAddNewDevice,
                extra: {
                  'id': null,
                  'device': null,
                  "cubit": context.read<DeviceCubit>(),
                },
              );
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
