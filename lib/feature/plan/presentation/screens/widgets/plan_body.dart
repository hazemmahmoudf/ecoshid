import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../../core/widgets/tips_widget.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import 'energy_plan_over_view_card.dart';

class PlanBody extends StatelessWidget {
  const PlanBody({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DeviceCubit>().state.allDevices;
    return SingleChildScrollView(
      child: (devices.isNotEmpty)
          ? Column(
              children: [
                const CustomAppBar(label: 'My Energy Plan', showBackIcon: false),
                SizedBox(height: 24.h),
                const EnergyPlanOverviewCard(),
                const TipsWidget(),
                Gap(100.h),
              ],
            )
          : const Column(
            children: [
              CustomAppBar(label: 'My Energy Plan', showBackIcon: false),
              Gap(50),
              NoDeviceWidget(),
            ],
          ),
    );
  }
}
