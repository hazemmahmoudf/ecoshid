import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../../core/widgets/tips_widget.dart';
import 'energy_plan_over_view_card.dart';

class PlanBody extends StatelessWidget {
  const PlanBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if(state.allDevices.isEmpty){
          return const NoDeviceWidget();
        }
        return Column(
          children: [
            const CustomAppBar(label: 'My Energy Plan', showBackIcon: false),
            SizedBox(height: 24.h),
            const EnergyPlanOverviewCard(),
            const TipsWidget(),
            SizedBox(height: 50.h),

          ],
        );
      },
    );
  }
}
