import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/core/widgets/tips_widget.dart';
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_cubit.dart';
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_state.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/consumption_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/device_usage_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/report_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void initState() {
    super.initState();
    // جلب الأجهزة لضمان تحديث الحالة
    context.read<AllDevicesCubit>().getAllDevices();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (devices, _, _, _) {
            if (devices.isEmpty) {
              return RefreshIndicator(
                color: AppColors.kColor,
                onRefresh: () async => context.read<AllDevicesCubit>().getAllDevices(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: NoDeviceWidget(
                    appBar: const CustomAppBar(label: "Reports", showBackIcon: false),
                  ),
                ),
              );
            }
            return RefreshIndicator(
              color: AppColors.kColor,
              onRefresh: () async {
              },
              child: _reportsBody(context),
            );
          },
          orElse: () => RefreshIndicator(
            color: AppColors.kColor,
            onRefresh: () async => context.read<AllDevicesCubit>().getAllDevices(),
            child: _reportsBody(context),
          ),
        );
      },
    );
  }
}

Widget _reportsBody(BuildContext context) {
  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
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
        Gap(50.h),
      ],
    ),
  );
}