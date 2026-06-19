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
    final total = consumption?.today?.total ?? 0.0;
    final cost = consumption?.today?.cost ?? 0.0;

    final formattedTotal = total.toStringAsFixed(2);
    final formattedCost = cost.toStringAsFixed(2);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 16.h,
          horizontal: 16.w,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  'Today',
                  style: Theme.of(context).textTheme.titleMedium
                ),

                const Spacer(),

                Text(
                  "${DateTime.now().day} ${DataConstants.months[DateTime.now().month - 1]}, ${DateTime.now().year}",
                  style: Theme.of(context).textTheme.bodySmall
                ),
              ],
            ),

            SizedBox(height: 12.h),

            Divider(
              color: AppColors.borderLineColor,
              thickness: 1,
              height: 1.h,
            ),

            SizedBox(height: 12.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: ValueDisplayWidget(
                    iconName: AppIcons.power,
                    label: 'Consumption',
                      isWhiteIcon: true,
                    value: '$formattedTotal kWh',
                    isConsumption: true,
                    consumption: '$formattedCost EGP',
                  ),
                ),

                SizedBox(
                  height: 45.h,
                  child: VerticalDivider(
                    indent: 2.h,
                    endIndent: 2.h,
                    color: AppColors.borderLineColor,
                    thickness: 1,
                  ),
                ),

                Expanded(
                  child: ValueDisplayWidget(
                    iconName: AppIcons.temp,
                    label: 'Temperature',
                    value: '24°C',
                    isWhiteIcon: true,
                    consumption: "",
                    isConsumption: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
