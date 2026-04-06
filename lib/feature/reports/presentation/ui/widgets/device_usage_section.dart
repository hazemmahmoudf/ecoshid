import 'package:ecoshid/feature/reports/presentation/ui/widgets/small_pie_label_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';

class DeviceUsageSection extends StatelessWidget {
  const DeviceUsageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: kBoxDecoration(
        isGradient: true,
      ).copyWith(border: Border.all(color: AppColors.borderLineColor)),
      child: Column(
        children: [
          Text(
            "Device Usage Breakdown",
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontSize: 16.sp),
          ),
          Gap(24.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SmallPieLabelWidget(
                      percent: 50,
                      title: 'Air conditioner :',
                      color: AppColors.primaryColor,
                    ),
                    Gap(10.h),
                    const SmallPieLabelWidget(
                      percent: 25,
                      title: 'Fridge :',
                      color: AppColors.secondaryColor,
                    ),
                    Gap(10.h),
                    const SmallPieLabelWidget(
                      percent: 10,
                      title: 'Smart TV :',
                      color: AppColors.skyBlueColor,
                    ),
                    Gap(10.h),
                    const SmallPieLabelWidget(
                      percent: 10,
                      title: 'Washing machine :',
                      color: AppColors.orangeColor,
                    ),
                    Gap(10.h),
                    const SmallPieLabelWidget(
                      percent: 5,
                      title: 'Others :',
                      color: AppColors.mintGreenColor,
                    ),
                  ],
                ),
              ),

              Expanded(
                flex: 1,
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 0,
                      sections: [
                        PieChartSectionData(
                          value: 50,
                          color: AppColors.primaryColor,
                          showTitle: false,
                          radius: 60,
                        ),
                        PieChartSectionData(
                          value: 25,
                          color: AppColors.secondaryColor,
                          showTitle: false,
                          radius: 60,
                        ),
                        PieChartSectionData(
                          value: 10,
                          color: AppColors.skyBlueColor,
                          showTitle: false,
                          radius: 60,
                        ),
                        PieChartSectionData(
                          value: 10,
                          color: AppColors.orangeColor,
                          showTitle: false,
                          radius: 60,
                        ),
                        PieChartSectionData(
                          value: 5,
                          color: AppColors.mintGreenColor,
                          showTitle: false,
                          radius: 60,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Gap(20.h),
            ],
          ),
        ],
      ),
    );
  }
}
