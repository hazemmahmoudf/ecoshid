import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/utils/date_extensions.dart';
import '../../../home/presentation/screens/widgets/device_card.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';

class DeviceGridSection extends StatelessWidget {
  const DeviceGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      buildWhen: (previous, current) =>
      previous.getDevicesStatus != current.getDevicesStatus ||
          previous.filteredDevices != current.filteredDevices,
      builder: (context, state) {
        final devices = state.filteredDevices;

        if (state.getDevicesStatus == RequestState.loading) {
          return gridIsLoading();
        }

        if (state.getDevicesStatus == RequestState.failure) {
          return const SizedBox.shrink();
        }

        return GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 0.8,
          ),
          itemCount: devices.length,
          itemBuilder: (context, index) {
            final device = devices[index];

            return DeviceCard(
              id: device.id,
              title: device.name.capitalizeFirst(),
              consumption: '${
                device.lastReading?.todayConsumption.toStringAsFixed(4)?? '0.0'
              } kwh',
              leftIcon: device.category.categoryIcon,
              rightIcon: AppIcons.bluetooth,
              location: device.location.name,
              status: device.status,
              onTap: () {
                context.read<DeviceCubit>().getDeviceHealth(device.id);
                context.push(
                  "${AppRouter.kMainLayout}${AppRouter.kDeviceDetails}/${device.id}",
                );
              },
            )
                .animate()
                .fade(duration: 300.ms, delay: (index * 100).ms)
                .slideY(begin: 0.2, end: 0)
                .scale(begin: const Offset(.95, .95));
          },
        );
      },
    );
  }
}

Widget gridIsLoading() {
  return Skeletonizer(
    enabled: true,
    child: GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return const DeviceCard(
          id: '',
          isLoading: true,
          title: "         ",
          consumption: '17.4 Kwh',
          leftIcon: "    ",
          rightIcon: AppIcons.bluetooth,
          location: '',
          status: '',
        );
      },
    ),
  );
}