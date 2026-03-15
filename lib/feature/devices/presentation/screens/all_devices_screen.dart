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
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        // حالة عدم وجود أجهزة نهائياً (ليست في حالة تحميل)
        if (state.getDevicesStatus != RequestState.loading && state.allDevices.isEmpty) {
          return const Column(
            children: [
              CustomAppBar(label: 'Devices', showBackIcon: false),
              Gap(50),
              NoDeviceWidget(),
            ],
          );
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
                  await context.push(AppRouter.kAddNewDevice);
                },
              ),
              Column(
                children: [
                  SizedBox(height: 24.h),
                  // الـ FilterSection يظهر دائماً بدون Loading
                  const FilterSection(),
                  SizedBox(height: 32.h),

                  // الـ DeviceGridSection هو اللي هيتعامل مع حالة الـ Loading داخلياً
                  const DeviceGridSection(),

                  const Gap(100),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
