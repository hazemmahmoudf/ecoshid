import 'package:ecoshid/core/widgets/device_card_placeholder.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/date_extensions.dart';
import '../../../../core/utils/request_state.dart';
import '../../../home/presentation/screens/widgets/device_card.dart';

class DeviceGridSection extends StatelessWidget {
  const DeviceGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 0.75,
          ),
          itemCount: (RequestState.loading == state.getDevicesState)
              ? 4
              : state.devices.length,
          itemBuilder: (context, index) {
            final devices = state.devices;
            if (state.getDevicesState == RequestState.loading) {
              return const DeviceCardPlaceholder();
            }
            if (state.devices.isEmpty) {
              return const SizedBox.shrink();
            }
            return DeviceCard(
                title: devices[index].name.capitalizeFirst(),
              consumption: '17.4 Kwh',
              leftIcon:
              // state.categories[index].iconUrl??
                  AppIcons.devices,
              rightIcon: AppIcons.bluetooth,
              onTap: (){
                context.push(
                  AppRouter.kDeviceDetails,
                  extra: devices[index].id,
                );
              }, location: '',
            ).animate()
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
