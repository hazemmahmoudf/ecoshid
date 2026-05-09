// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/helper/functions/box_decoation.dart';
import 'package:ecoshid/core/widgets/info_tile.dart';
import 'package:ecoshid/feature/device_details/presentation/widget/performance_guage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/shared/models/device_model.dart';
import '../../data/models/health_model.dart';


class UsageSummary extends StatelessWidget {
  const UsageSummary({super.key, required this.health, this.device, required this.isLoading});

  final HealthModel? health;
  final DeviceModel? device;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final String voltage = health?.lastReading?.voltage.toString() ?? '0';
    final String ampere = health?.lastReading?.current.toString() ?? '0';
    final String lastUpdateText = health?.lastReading?.timestamp ?? 'Never';
    final String cost = health?.lastReading?.todayEstimatedCost.toString() ?? '0';


    double getStateDevice(num currentPower, num maxPower) {
      if (maxPower == 0) return 0;
      return (currentPower / maxPower) * 100;
    }

    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 16.0.h,
          horizontal: 8.w,
        ),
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
               isLoading? const SizedBox(height: 100,): PerformanceGauge(
                  value: getStateDevice(
            health?.lastReading?.power ?? 0,
              device?.thresholds?.maxPower ?? 0,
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
                        type: 'good',
                      ),
                    ),

                    Expanded(
                      child: InfoTile(
                        label: 'Current Voltage',
                        value: '$voltage V',
                        isPower: true,
                        icon: AppIcons.power,
                        type: 'good',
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
    );
  }
}