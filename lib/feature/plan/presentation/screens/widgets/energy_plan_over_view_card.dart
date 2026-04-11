// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../../core/widgets/present_indicator.dart';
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
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Monthly Plan – ${DataConstants.months[DateTime.now().month - 1]} ${DateTime.now().year}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.background2Color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            Gap(24.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const InfoTile(
                        type: "",
                        label: 'Average Daily Use',
                        value: '12.5 kWh',
                        icon: AppIcons.power,
                      ),
                      Gap(14.h),
                      const InfoTile(
                        type: "",
                        label: 'Estimated Cost',
                        value: '4.75 EGP',
                        icon: AppIcons.money,
                      ),
                      Gap(14.h),
                      InfoTile(
                        type: "",
                        label: 'Billing Cycle',
                        value:
                            '${DateTime.now().day - (DateTime.now().day - 1)} ${DataConstants.months[DateTime.now().month - 1]} – ${DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day} ${DataConstants.months[DateTime.now().month - 1]}',
                        icon: AppIcons.timer2,
                      ),
                    ],
                  ),
                ),

                Gap(12.w),

                SizedBox(
                  width: 155.w,
                  height: 175.h,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: SizedBox(
                      width: 155,
                      height: 175,
                      child: PresentIndicator(
                        percent: 0.7,
                        label: 'Complete',
                        value: '70 %',
                        radius: 65.r,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Gap(24.h),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                LabelValueColumn(label: 'Limit', value: '350 kWh'),
                LabelValueColumn(label: 'Used', value: '245 kWh'),
                LabelValueColumn(label: 'Remaining', value: '105 kWh'),
              ],
            ),

            Gap(24.h),

            const UsageTipsCard(
              tips: [
                'You’ve used 70% of your monthly limit.',
                'Keep saving to avoid extra charges.',
                'Current Plan: (350 kWh / month).',
              ],
            ),
            Gap(20.h),
            CustomButton(
              onPressed: () {
                context.push(AppRouter.kAddPlan);
              },
              child: Text(
                'Add Plan',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            CustomButton(
              isActive: false,
              color: AppColors.bgCardColor,
              borderWidth: 1,
              onPressed: () {
                context.push(AppRouter.kEditPlan);
              },
              child: Text(
                'Edit Plan',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
