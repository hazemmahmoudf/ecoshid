import 'package:ecoshid/feature/devices/presentation/screens/device_details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/date_extensions.dart';
import '../../../../core/utils/request_state.dart';
import '../../../home/presentation/screens/widgets/device_card.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';

class DeviceGridSection extends StatelessWidget {
  const DeviceGridSection({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      buildWhen: (previous, current) =>
          previous.getDevicesStatus != current.getDevicesStatus||
          previous.filteredDevices != current.filteredDevices||
          previous.device != current.device
      ,
      builder: (context, state) {
        final devices = state.filteredDevices;

        if (state.getDevicesStatus == RequestState.loading) {
          return Skeletonizer(enabled: true, child: gridCardLoad());
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 0.75,
          ),
          itemCount: devices.length,
          itemBuilder: (context, index) {
            final device = devices[index];

            return DeviceCard(
                  title: device.name.capitalizeFirst(),
                  consumption: '17.4 Kwh',
                  leftIcon: device.category.iconUrl,
                  rightIcon: AppIcons.bluetooth,
                  location: '',
                  onTap: () {
                    context.push(
                      AppRouter.kDeviceDetails,
                      extra: {"deviceId": device.id.toString(),
                        "cubit": context.read<DeviceCubit>()
                      },
                    );
                  },
                )
                .animate()
                .fade(duration: 300.ms, delay: (index * 100).ms)
                .slideY(
                  begin: 0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: (index * 100).ms,
                )
                .scale(
                  begin: const Offset(.95, .95),
                  duration: 300.ms,
                  delay: (index * 100).ms,
                );
          },
        );
      },
    );
  }
}

Widget gridCardLoad() {
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 16.w,
      mainAxisSpacing: 16.h,
      childAspectRatio: 0.75,
    ),
    itemCount: 4,
    itemBuilder: (context, index) {
      return DeviceCard(
        title: "    ",
        consumption: '17.4 Kwh',
        leftIcon: AppIcons.devices,
        rightIcon: AppIcons.bluetooth,
        onTap: () {},
        location: '',
      );
    },
  );
}
