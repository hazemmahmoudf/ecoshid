import 'package:ecoshid/feature/reports/logic/top_device/top_device_cubit.dart';
import 'package:ecoshid/feature/reports/logic/top_device/top_device_state.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/small_pie_label_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../data/models/top_devices_response.dart';

class DeviceUsageSection extends StatelessWidget {
  const DeviceUsageSection({super.key});

  static const List<Color> _chartColors = [
    AppColors.skyBlueColor,
    AppColors.secondaryColor,
    AppColors.primaryColor,
    AppColors.orangeColor,
    AppColors.mintGreenColor,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopDeviceCubit, TopDeviceState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => Skeletonizer(
            enabled: true,
            child: _buildDeviceUsageSection(
              context,
              List.generate(3, (index) => TopDevice(name: "Device Name Placeholder", percentage: 20)),
            ),
          ),
          error: (errorModel) {
            if (errorModel.code == 404) return const SizedBox.shrink();
            return _buildErrorWidget(errorModel.message ?? "Something went wrong");
          },
          success: (response) {
            final devices = response.data?.devices ?? [];
            if (devices.isEmpty) return const SizedBox.shrink();
            return _buildDeviceUsageSection(context, devices);
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildErrorWidget(String message) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: kBoxDecoration(
        isGradient: true,
      ).copyWith(border: Border.all(color: AppColors.errorColor.withValues(alpha: 0.2))),
      child: Column(
        children: [
          Icon(Icons.info_rounded, color: AppColors.errorColor.withValues(alpha: 0.6), size: 40.r),
          Gap(12.h),
          Text(
            "Something went wrong",
            style: TextStyle(color: Colors.white, fontSize:14.sp ,fontWeight: FontWeight.w600),
          ),
          Gap(4.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, fontSize: 12.sp),
          ),
        ],
      ),
    );
  }
}

Widget _buildDeviceUsageSection(BuildContext context, List<TopDevice> devices) {
  return Container(
    padding: EdgeInsets.all(16.r),
    decoration: kBoxDecoration(isGradient: true).copyWith(border: Border.all(color: AppColors.borderLineColor)),
    child: Column(
      children: [
        Text(
          "Device Usage Breakdown",
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith( fontWeight: FontWeight.w600),
        ),
        Gap(24.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(devices.length, (index) {
                  final device = devices[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: SmallPieLabelWidget(
                      percent: (device.percentage ?? 0).toInt(),
                      title: '${device.name ?? ''} :',
                      color: DeviceUsageSection._chartColors[index % DeviceUsageSection._chartColors.length],
                    ),
                  );
                }),
              ),
            ),
            Gap(10.w),
            Expanded(
              flex: 2,
              child: AspectRatio(
                aspectRatio: 1.0,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 0,
                    sections: List.generate(devices.length, (index) {
                      final device = devices[index];
                      return PieChartSectionData(
                        value: device.percentage ?? 0,
                        color: DeviceUsageSection._chartColors[index % DeviceUsageSection._chartColors.length],
                        showTitle: false,
                        radius: 50.r,
                      );
                    }),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
