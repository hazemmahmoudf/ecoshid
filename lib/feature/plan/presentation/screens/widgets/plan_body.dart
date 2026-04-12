import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/utils/request_state.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../../core/widgets/tips_widget.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import '../../../../devices/logic/device/device_state.dart';
import 'energy_plan_over_view_card.dart';

class PlanBody extends StatelessWidget {
  const PlanBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state.getDevicesStatus == RequestState.loading) {
          return Skeletonizer(enabled: true, child: _planBody(context));
        } else if (state.getDevicesStatus == RequestState.success) {
          if (state.allDevices.isEmpty) {
            return NoDeviceWidget(
              appBar: const CustomAppBar(
                label: 'My Energy Plan',
                showBackIcon: false,
              ),
            );
          }
          return _planBody(context);
        } else {
          return Column(
            children: [
              const CustomAppBar(
                label: 'My Energy Plan',
                showBackIcon: false,
              ),
              SizedBox(height: 100.h),
              WidgetFailure(
                errorModel: state.errorModel,
                onRetry: () {
                  context.read<DeviceCubit>().getDevices();
                },
              ),
            ],
          );
        }
      },
    );
  }
}

Widget _planBody(BuildContext context) {
  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: Column(
      children: [
        const CustomAppBar(label: 'My Energy Plan', showBackIcon: false),
        SizedBox(height: 24.h),
        const EnergyPlanOverviewCard(),
        const TipsWidget(),
      ],
    ),
  );
}