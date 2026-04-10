
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/filter_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../core/utils/request_state.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import '../widgets/device_grid_section.dart';

class AllDevicesScreen extends StatefulWidget {
  const AllDevicesScreen({super.key});

  @override
  State<AllDevicesScreen> createState() => _AllDevicesScreenState();
}

class _AllDevicesScreenState extends State<AllDevicesScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        return displayState(state, context);
      },
    );
  }
}
Widget displayState(DeviceState state, BuildContext context) {

  if (state.getDevicesStatus == RequestState.success) {
    if (state.allDevices.isEmpty) {
      return NoDeviceWidget(appBar:   const CustomAppBar(
        label: 'Devices',
        showBackIcon: false,
        isDevices: false,
      ),);
    } else {
      return devicesScreen(context);
    }
  } else if (state.getDevicesStatus == RequestState.failure) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomAppBar(
            label: 'Devices',
            showBackIcon: false,
            isDevices: true,
          ),
          SizedBox(height: 24.h),
          const FilterSection(),
          SizedBox(height: 50.h),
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
        ],
      ),
    );
  } else {
    return devicesScreen(context);
  }
}

Widget devicesScreen(BuildContext context) {
  return RefreshIndicator(
    color: AppColors.primaryColor,
    backgroundColor: Colors.transparent,
    onRefresh: () async {
      context.read<DeviceCubit>().getDevices();
    },
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          const CustomAppBar(
            label: 'Devices',
            showBackIcon: false,
            isDevices: true,
          ),
          SizedBox(height: 24.h),
          const FilterSection(),
          SizedBox(height: 32.h),
          const DeviceGridSection(),
          const Gap(100),
        ],
      ),
    ),
  );
}
