import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/device_grid_section.dart';
import 'package:ecoshid/feature/devices/presentation/widgets/filter_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';


class AllDevicesBody extends StatefulWidget {
  const AllDevicesBody({super.key});

  @override
  State<AllDevicesBody> createState() => _AllDevicesBodyState();
}

class _AllDevicesBodyState extends State<AllDevicesBody>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: BlocBuilder<DeviceCubit, DeviceState>(
          builder: (context, state) {
            if(state.allDevices.isEmpty){
              return const NoDeviceWidget();
            }
            return Column(
              children: [
                CustomAppBar(
                  label: 'Devices',
                  showBackIcon: false,
                  isDevices: true,
                  onTap: () {
                    context.go(AppRouter.kAddNewDevice);
                  },
                ),
                SizedBox(height: 40.h),
                const FilterSection(),
                const DeviceGridSection(),
                const Gap(100)

              ],
            );
          },
        )
    );
  }

  @override
  bool get wantKeepAlive => true;
}
