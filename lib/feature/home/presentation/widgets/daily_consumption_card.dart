import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/constants/data_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import 'value_display_widget.dart';

class DailyConsumptionCard extends StatelessWidget {
  final dynamic consumption;

  const DailyConsumptionCard({
    super.key,
    this.consumption,
  });

  @override
  Widget build(BuildContext context) {
    // Format numbers to 4 decimal places
    final total = consumption?.today?.total ?? 0.0;
    final cost = consumption?.today?.cost ?? 0.0;

    final formattedTotal = total.toStringAsFixed(4);
    final formattedCost = cost.toStringAsFixed(4);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Today',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Spacer(),
                Text(
                  "${DateTime.now().day} ${DataConstants.months[DateTime.now().month - 1]} , ${DateTime.now().year}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.primaryTextColor, fontSize: 14.sp),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: const Divider(
                  color: AppColors.borderLineColor, thickness: 1),
            ),
            Row(
              children: [
                Expanded(
                  child: ValueDisplayWidget(
                    iconName: AppIcons.power,
                    label: 'Consumption',
                    value: '$formattedTotal kWh',
                    isConsumption: true,
                    consumption: '$formattedCost EGP',
                  ),
                ),
                SizedBox(
                  height: 60.h,
                  child: const VerticalDivider(
                    indent: 12,
                    endIndent: 12,
                    color: AppColors.borderLineColor,
                    thickness: 1.5,
                  ),
                ),
                Expanded(
                  child: const ValueDisplayWidget(
                    iconName: AppIcons.temp,
                    label: 'Temperature',
                    value: '24 C',
                    isWhiteIcon: true,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}