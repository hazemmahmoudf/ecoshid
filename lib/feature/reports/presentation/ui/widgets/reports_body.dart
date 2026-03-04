import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/tips_widget.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/consumption_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/device_usage_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/report_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/widgets/no_device_widget.dart';


class ReportsBody extends StatelessWidget {
  const ReportsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: BlocBuilder<DeviceCubit, DeviceState>(
        builder: (context, state) {
          if(state.allDevices.isEmpty){
            return const NoDeviceWidget();
          }
          return Column(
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
              Gap(100.h),

            ],
          );
        },
      ),
    );
  }
}

