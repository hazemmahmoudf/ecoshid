import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/constants/data_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import 'value_display_widget.dart';

class DailyConsumptionCard extends StatelessWidget {
  const DailyConsumptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLineColor, width: 0.1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child:

        Column(
          children: [
            Row(
              children: [
                Text(
                  'Today',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const  Spacer(),
                Text(
                  "${DateTime.now().day} ${DataConstants.months[DateTime.now().month-1]} , ${DateTime.now().year}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.primaryTextColor,
                      fontSize: 14.sp
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: const Divider(color: AppColors.borderLineColor, thickness: 1),
            ),
            Row(
              children: [
                Expanded(
                  child: const ValueDisplayWidget(
                    iconName: AppIcons.power,
                    label: 'Consumption',
                    value: '12.4 kWh',
                    isConsumption: true,
                    consumption: '335 EGP',
                  ),
                ),
                SizedBox(
                  height: 60.h,
                  child:const VerticalDivider(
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