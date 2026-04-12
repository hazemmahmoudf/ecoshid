// ignore_for_file: deprecated_member_use
import 'package:ecoshid/core/constants/data_constants.dart';
import 'package:ecoshid/feature/devices/logic/device/device_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../core/utils/request_state.dart';
import '../../logic/device/device_cubit.dart';
import 'performance_guage.dart';

class UsageSummary extends StatelessWidget {
  const UsageSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state.device == null) {
          return const SizedBox();
        }
        final device = state.device!;
        final lastReading = state.health?.lastReading;
        final String voltage = lastReading?.voltage.toString() ?? '0';
        final String ampere = lastReading?.current.toString() ?? '0';
        final lastTimestamp = lastReading?.timestamp;

        final lastUpdateText = lastTimestamp != null
            ? DataConstants.formatDuration(DateTime.parse(lastTimestamp))
            : 'Never';

        final cost = lastReading?.todayEstimatedCost.toString() ?? '0';

        final typeAmpere = state.analyzeReadings
            .firstWhere((e) => e?.id == 1, orElse: () => null)
            ?.type;
        final typeVoltage = state.analyzeReadings
            .firstWhere((e) => e?.id == 0, orElse: () => null)
            ?.type;
        double getStateDevice(num currentPower, num maxPower) {
          if (maxPower == 0) return 0;
          return (currentPower / maxPower) * 100;
        }

        return Skeletonizer(
          enabled: state.getDeviceHealthStatus == RequestState.loading,
          child: Container(
            decoration: kBoxDecoration(
              boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
              hasBoxShadow: true,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 8.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Usage Summary',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Track your device’s daily performance.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      (state.getDeviceHealthStatus == RequestState.loading)
                          ? SizedBox(height: 150)
                          : PerformanceGauge(
                              value: getStateDevice(
                                state.health?.lastReading?.power ?? 0,
                                device.thresholds?.maxPower ?? 0,
                              ),
                            ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: InfoTile(
                              label: 'Current Ampere',
                              value: '$ampere A',
                              isPower: true,
                              icon: AppIcons.power_2,
                              type: typeAmpere ?? "",
                            ),
                          ),
                          Expanded(
                            child: InfoTile(
                              label: 'Current Voltage',
                              value: '$voltage V',
                              isPower: true,
                              icon: AppIcons.power,
                              type: typeVoltage ?? "",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 18.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: InfoTile(
                              label: 'Last Update',
                              value: lastUpdateText,
                              icon: AppIcons.timer2,
                              type: '',
                            ),
                          ),
                          Expanded(
                            child: InfoTile(
                              label: 'Estimated Cost',
                              value: '$cost EGP',
                              icon: AppIcons.money,
                              type: '',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
