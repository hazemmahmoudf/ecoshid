import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/widgets/custom_buttom.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../home/presentation/screens/widgets/present_indicator.dart';
import '../../../../home/presentation/screens/widgets/usage_tips_card.dart';

class PlanBody extends StatelessWidget {
  const PlanBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'My Energy Plan'),
        SizedBox(height: 24.h),
        Container(
          // height: 420.h,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderLineColor, width: 0.1),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 10.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Monthly Plan – october 2025 ',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    SizedBox(width: 8.w),
                    SvgPicture.asset(
                      AppIcons.arrowDown,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ],
                ),
                SizedBox(height: 32.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InfoTile(
                          label: 'Average Daily Use:',
                          value: '12.5 kWh',
                          icon: AppIcons.power,
                        ),
                        SizedBox(height: 16.h),
                        InfoTile(
                          label: 'Estimmated Cost',
                          value: '4.75 EGP',
                          icon: AppIcons.money,
                        ),
                        SizedBox(height: 16.h),
                        InfoTile(
                          label: 'Billing Cycle',
                          value: '1 Oct – 31 Oct',
                          icon: AppIcons.timer2,
                        ),
                      ],
                    ),
                    Spacer(),
                    PresentIndicator(
                      percent: 0.3,
                      label: 'Complete: ',
                      value: '70 %',
                      radius: 90,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                UsageTipsCard(
                  tips: [
                    'You’ve used 70% of your monthly limit.',
                    'Keep saving to avoid extra charges.',
                    'Current Plan: (350 kWh / month).',
                  ],
                ),
                SizedBox(height: 32.h),
                CustomButton(
                  onPressed: () {
                    //context.pushNamed('/plan');
                  },
                  child: Text(
                    'Add Plan',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
