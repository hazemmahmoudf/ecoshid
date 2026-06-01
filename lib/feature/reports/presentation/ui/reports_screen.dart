import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_cubit.dart';
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_state.dart';
import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:ecoshid/feature/reports/presentation/cubit/reports_state.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/consumption_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/device_usage_section.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/report_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/widgets/custom_snackbar.dart';
import '../../logic/month_usage/month_usage_cubit.dart';
import '../../logic/month_usage/month_usage_state.dart';
import '../../logic/monthly_consumption/monthly_consumption_cubit.dart';
import '../../logic/top_device/top_device_cubit.dart';
import '../../logic/weekly_consumption/weekly_consumption_cubit.dart';
import '../../logic/yearly_consumption/yearly_consumption_cubit.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AllDevicesCubit>().getAllDevices();
    _fetchReports(context);
  }

  void _fetchReports(BuildContext context, {int? year, int? month}) {
    context.read<MonthUsageCubit>().getMonthUsage(year: year, month: month);
    context.read<WeeklyConsumptionCubit>().getWeeklyConsumption(year: year, month: month);
    context.read<MonthlyConsumptionCubit>().getMonthlyConsumption(year: year);
    context.read<YearlyConsumptionCubit>().getYearlyConsumption(year: year);
    context.read<TopDeviceCubit>().getTopDevices(year: year, month: month);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ReportsCubit, ReportsState>(
          listenWhen: (previous, current) => previous.selectedDate != current.selectedDate,
          listener: (context, state) {
            _fetchReports(context, year: state.selectedDate.year, month: state.selectedDate.month);
          },
        ),
        BlocListener<MonthUsageCubit, MonthUsageState>(
          listener: (context, state) {
            state.maybeWhen(
              error: (error) {
                if (error.message?.toLowerCase().contains('plan') ?? false) {
                  final reportsCubit = context.read<ReportsCubit>();
                  if (reportsCubit.state.previousDate != null) {
                    CustomSnackBar.showError(context, error.message ?? 'No plan found for the selected date.');
                    reportsCubit.revertDate();
                  }
                }
              },
              orElse: () {},
            );
          },
        ),
      ],
      child: BlocBuilder<AllDevicesCubit, AllDevicesState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (devices, _, _, _) {
              if (devices.isEmpty) {
                return RefreshIndicator(
                  color: AppColors.kColor,
                  onRefresh: () async => context.read<AllDevicesCubit>().getAllDevices(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: NoDeviceWidget(appBar: const CustomAppBar(label: "Reports", showBackIcon: false)),
                  ),
                );
              }
              return RefreshIndicator(
                color: AppColors.kColor,
                onRefresh: () async {
                  final reportsCubit = context.read<ReportsCubit>();
                  final allDevicesCubit = context.read<AllDevicesCubit>();

                  final currentDate = reportsCubit.state.selectedDate;

                  await allDevicesCubit.getAllDevices();

                  if (!context.mounted) return;

                  _fetchReports(
                    context,
                    year: currentDate.year,
                    month: currentDate.month,
                  );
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
      ),
    );
  }
}

Widget _reportsBody(BuildContext context) {
  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: Column(
      children: [
        const CustomAppBar(label: "Reports", showBackIcon: false),
        Gap(20.h),
        const ReportSummaryCard(),
        Gap(20.h),
        const ConsumptionSection(),
        Gap(20.h),
        const DeviceUsageSection(),
        Gap(10.h),
      ],
    ),
  );
}
