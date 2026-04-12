
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/tips_widget.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/consumption_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/device_usage_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/report_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/no_device_widget.dart';
import '../../../devices/logic/device/device_cubit.dart';
import '../../../devices/logic/device/device_state.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state.getDevicesStatus == RequestState.loading) {
          return Skeletonizer(enabled: true, child: _reportsBody(context));
        } else if (state.getDevicesStatus == RequestState.success) {
          if (state.allDevices.isEmpty) {
            return NoDeviceWidget(
              appBar: const CustomAppBar(label: "Reports", showBackIcon: false),
            );
          }
          return _reportsBody(context);
        } else {
          return Column(
            children: [
              const CustomAppBar(label: "Reports", showBackIcon: false),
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

Widget _reportsBody(BuildContext context) {
  return SingleChildScrollView(
    child: Column(
      children: [
        const CustomAppBar(label: "Reports", showBackIcon: false),
        Gap(24.h),
        const ReportSummaryCard(),
        const Gap(32),
        const ConsumptionSection(),
        Gap(20.h),
        const TipsWidget(),
        Gap(20.h),
        const DeviceUsageSection(),
        Gap(10.h),
      ],
    ),
  );
}
