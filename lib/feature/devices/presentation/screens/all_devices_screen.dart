import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/device_grid_section.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/filter_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';

class AllDevicesScreen extends StatefulWidget {
  const AllDevicesScreen({super.key});

  @override
  State<AllDevicesScreen> createState() => _AllDevicesScreenState();
}

class _AllDevicesScreenState extends State<AllDevicesScreen> {

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeviceCubit, DeviceState>(
      listenWhen: (previous, current) =>
          previous.createDeviceStatus != current.createDeviceStatus ||
          previous.updateDeviceStatus != current.updateDeviceStatus,
      listener: (context, state) {
        // if (state.createDeviceStatus == RequestState.success ||
        //     state.updateDeviceStatus == RequestState.success) {
        //   context.read<DeviceCubit>().getDevices();
        // }
      },
      child: BlocBuilder<DeviceCubit, DeviceState>(
        builder: (context, state) {
          final devices = state.allDevices;
          if (state.deleteDeviceStatus == RequestState.success) {
            if (devices.isEmpty) {
              return const NoDeviceWidget();
            }
          }
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                CustomAppBar(
                  label: 'Devices',
                  showBackIcon: false,
                  isDevices: true,
                  onTap: () async {
                    await context.push(
                      AppRouter.kAddNewDevice,
                    );
                  },
                ),
                SizedBox(height: 40.h),
                const FilterSection(),
                const DeviceGridSection(),
                const Gap(100),
              ],
            ),
          );
        },
      ),
    );
  }
}
