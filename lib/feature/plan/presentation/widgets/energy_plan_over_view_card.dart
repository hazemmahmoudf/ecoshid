import 'package:ecoshid/core/di/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/data_constants.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/info_tile.dart';
import '../../../../../core/widgets/present_indicator.dart';
import '../../../../../core/widgets/usage_tips_card.dart';
import '../../data/models/alerts.dart';
import '../../data/models/current_plan_response.dart';
import '../../data/models/plan_data.dart';
import '../../data/models/projection.dart';
import '../../data/repos/plan_repo.dart';
import '../../logic/edit_plan/edit_plan_cubit.dart';
import 'edit_plan_bottom_sheet.dart';
import 'label_value_coulmn.dart';

class EnergyPlanOverviewCard extends StatefulWidget {
  final CurrentPlanResponse? planResponse;
  final VoidCallback? onEditComplete;

  const EnergyPlanOverviewCard({super.key, this.planResponse, this.onEditComplete});

  @override
  State<EnergyPlanOverviewCard> createState() => _EnergyPlanOverviewCardState();
}

class _EnergyPlanOverviewCardState extends State<EnergyPlanOverviewCard> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final PlanData? planData = widget.planResponse?.data;
    final Projection? projection = widget.planResponse?.projection;
    final Alerts? alerts = widget.planResponse?.alerts;

    final maxKwh = planData?.maxKwh ?? 350.0;
    final currentUsage = planData?.currentUsage ?? 0.0;
    final maxCost = planData?.maxCost ?? 0.0;
    final progress = maxKwh == 0 ? 0 : (currentUsage / maxKwh) * 100;
    final percent = maxKwh == 0 ? 0.0 : (currentUsage / maxKwh).clamp(0.0, 1.0);
    final dailyAverage = projection?.dailyAverage ?? 0.0;
    final remainingKwh = (maxKwh - currentUsage).clamp(0.0, double.infinity);

    return Container(
      decoration: BoxDecoration(color: Colors.white.withAlpha(5), borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Monthly Plan – ${DataConstants.months[DateTime.now().month - 1]} ${DateTime.now().year}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.background2Color,
                fontWeight: FontWeight.w500,
                fontSize: 13.sp,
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
                  flex: 3,
                  child: Column(
                    children: [
                      InfoTile(
                        label: 'Average Daily Use',
                        value: '${dailyAverage.toStringAsFixed(2)} kWh',
                        icon: AppIcons.power,
                      ),
                      Gap(10.h),
                      InfoTile(
                        label: 'Estimated Cost',
                        value: '${planData?.currentCost.toStringAsFixed(2)?? '0.0'} EGP',
                        icon: AppIcons.money,
                      ),
                      Gap(10.h),
                      InfoTile(
                        label: 'Billing Cycle',
                        value:
                            '${DateTime.now().day - (DateTime.now().day - 1)} ${DataConstants.months[DateTime.now().month - 1]} – ${DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day} ${DataConstants.months[DateTime.now().month - 1]}',
                        icon: AppIcons.timer2,
                      ),
                    ],
                  ),
                ),
                Gap(12.w),
                Flexible(
                  flex: 2,
                  child: PresentIndicator(percent: percent, value: '${progress.toInt()}%', label: 'complete'),
                ),
              ],
            ),
            Gap(24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: LabelValueColumn(label: 'Limit', value: '${maxKwh.toStringAsFixed(0)} '),
                ),
                Expanded(
                  child: LabelValueColumn(label: 'Used', value: '${currentUsage.toStringAsFixed(2)} '),
                ),
                Expanded(
                  child: LabelValueColumn(label: 'Remaining', value: '${remainingKwh.toStringAsFixed(2)} '),
                ),
              ],
            ),
            Gap(15.h),
            UsageTipsCard(
              tips: _buildDynamicTips(planData, projection, alerts),
              status: _getStatus(alerts),
            ),
            Gap(20.h),
            CustomButton(
              height: 45.h,
              isActive: false,
              color: AppColors.bgCardColor,
              borderWidth: 1,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => BlocProvider(
                    create: (context) => EditPlanCubit(getIt<PlanRepo>(), planId: planData?.id ?? ''),
                    child: EditPlanBottomSheetContent(
                      formKey: _formKey,
                      currentCost: maxCost,
                      currentLimit: maxKwh,
                      onEditComplete: widget.onEditComplete,
                    ),
                  ),
                );
              },
              child: Text(
                'Edit Plan',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _buildDynamicTips(
      PlanData? planData,
      Projection? projection,
      Alerts? alerts,
      ) {
    if (alerts?.exceedingLimit == true) {
      return [
        'You have exceeded your monthly limit.',
        'Reduce high-power device usage or upgrade your plan.',
      ];
    }

    if (alerts?.completedEarly == true) {
      return [
        'Your monthly plan has ended early.',
        'Save energy or switch to a higher plan.',
      ];
    }

    if (alerts?.nearLimit == true) {
      return [
        'You are close to your monthly limit.',
        'Use electricity wisely for the rest of the month.',
      ];
    }

    return [
      'Your energy usage is on track.',
      'Keep your current usage habits.',
    ];
  }
}

UsageStatus _getStatus(Alerts? alerts) {
  if (alerts?.exceedingLimit == true) {
    return UsageStatus.danger;
  }

  if (alerts?.completedEarly == true) {
    return UsageStatus.danger;
  }

  if (alerts?.nearLimit == true) {
    return UsageStatus.warning;
  }

  return UsageStatus.excellent;
}