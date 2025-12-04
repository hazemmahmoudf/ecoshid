import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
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
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Today',
                  style: AppTheme.darkTheme.textTheme.headlineMedium,
                ),
                Spacer(),
                Text(
                  '22 sep , 2025',
                  style: AppTheme.darkTheme.textTheme.bodyLarge,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Divider(color: AppColors.borderLineColor, thickness: 1.5),
            ),
            SizedBox(
              height: 60.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ValueDisplayWidget(
                    iconName: AppIcons.power,
                    label: 'Consumption',
                    value: '12.4 kWh',
                  ),
                  VerticalDivider(
                    indent: 12,
                    endIndent: 12,
                    color: AppColors.borderLineColor,
                    thickness: 1.5,
                  ),
                  ValueDisplayWidget(
                    iconName: AppIcons.temp,
                    label: 'Temperature',
                    value: '24 C',
                    isWhiteIcon: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
