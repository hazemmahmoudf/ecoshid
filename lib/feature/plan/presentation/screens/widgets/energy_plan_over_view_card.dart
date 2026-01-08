// ignore_for_file: deprecated_member_use

import 'package:auto_size_text/auto_size_text.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import '../../../../../core/widgets/custom_buttom.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../home/presentation/screens/widgets/present_indicator.dart';
import '../../../../home/presentation/screens/widgets/usage_tips_card.dart';
import 'label_value_coulmn.dart';

class EnergyPlanOverviewCard extends StatelessWidget {
  const EnergyPlanOverviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: kBoxDecoration(
        boxShadowColor: AppColors.primaryColor.withOpacity(0.1),
        hasBoxShadow: true,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AutoSizeText(
                  'Monthly Plan – october 2025 ',
                  style: Theme.of(context).textTheme.titleMedium,
                  minFontSize: 10,
                  maxFontSize: 15,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                SizedBox(width: 8.w),
                SvgPicture.asset(AppIcons.arrowDown, width: 20.w, height: 20.h),
              ],
            ),
            SizedBox(height: 32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const InfoTile(
                      label: 'Average Daily Use',
                      value: '12.5 kWh',
                      icon: AppIcons.power,
                    ),
                    SizedBox(height: 16.h),
                    const InfoTile(
                      label: 'Estimmated Cost',
                      value: '4.75 EGP',
                      icon: AppIcons.money,
                    ),
                    SizedBox(height: 16.h),
                    const InfoTile(
                      label: 'Billing Cycle',
                      value: '1 Oct – 31 Oct',
                      icon: AppIcons.timer2,
                    ),
                  ],
                ),
                const Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: PresentIndicator(
                      percent: 0.7,
                      label: 'Complete',
                      value: '70 %',
                      radius: 80,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LabelValueColumn(label: 'Limit', value: '350 kWh'),
                  LabelValueColumn(label: 'Used', value: '245 kWh'),
                  LabelValueColumn(label: 'Remaining', value: '105 kWh'),
                ],
              ),
            ),
            const UsageTipsCard(
              tips: [
                'You’ve used 70% of your monthly limit.',
                'Keep saving to avoid extra charges.',
                'Current Plan: (350 kWh / month).',
              ],
            ),
            SizedBox(height: 12.h),
            CustomButton(
              onPressed: () {
                context.pushNamed(AppRoutes.monthlyPlan);
              },
              child: Text(
                'Add Plan',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
