import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/helper/functions/box_decoation.dart';
import 'package:ecoshid/core/widgets/info_tile.dart';
import 'package:ecoshid/feature/device_details/presentation/widget/performance_guage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/data_constants.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../data/models/analyze_reading_model.dart';
import '../../data/models/health_model.dart';

class UsageSummary extends StatelessWidget {
  const UsageSummary({
    super.key,
    required this.health,
    this.device,
    required this.isLoading,
    required this.analyzeReadings,
  });

  final HealthModel? health;
  final DeviceModel? device;
  final List<AnalyzeReadingModel> analyzeReadings;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final String? lastUpdate = health?.lastReading?.timestamp;


    final String cost = health?.lastReading?.todayEstimatedCost.toString() ?? '0';
    AnalyzeReadingModel? currentReading;
    AnalyzeReadingModel? powerReading;

    for (final reading in analyzeReadings) {
      final type = reading.type?.toLowerCase() ?? '';

      if (type.contains('current')) {
        currentReading = reading;
      } else if (type.contains('power')) {
        powerReading = reading;
      }
    }

    final num currentValue = health?.lastReading?.current ?? 0;
    final num powerValue = health?.lastReading?.voltage ?? 0;


    double getStateDevice(num currentPower, num maxPower) {
      if (maxPower == 0) return 0;

      return (currentPower / maxPower) * 100;
    }

    return Container(
      decoration: kBoxDecoration(boxShadowColor: AppColors.primaryColor.withValues(alpha: 0.1), hasBoxShadow: true),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Usage Summary', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                )),

               Gap( 8.h),

                Text('Track your device’s daily performance.', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),

            Gap( 24.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                isLoading
                    ?   Gap( 120.h)
                    : PerformanceGauge(
                        value: getStateDevice(health?.lastReading?.power ?? 0, device?.thresholds?.maxPower ?? 0),
                      ),

                SizedBox(height: 16.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: InfoTile(
                        label: 'Current Ampere',
                        value: '${DataConstants.formatDouble(currentValue)} A',
                        icon: AppIcons.power_2,
                      ),
                    ),

                    Expanded(
                      child: InfoTile(
                        label: 'Current Voltage',
                        value: '${DataConstants.formatDouble(powerValue)} V',
                        icon: AppIcons.power,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 18.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: InfoTile(label: 'Last Update', value:DataConstants.formatDuration(lastUpdate), icon: AppIcons.timer2,),
                    ),

                    Expanded(
                      child: InfoTile(label: 'Estimated Cost', value: '$cost EGP', icon: AppIcons.money,),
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
