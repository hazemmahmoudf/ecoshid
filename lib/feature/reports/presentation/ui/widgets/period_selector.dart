import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import '../../../../../core/helper/functions/show_custom_date_picker.dart';
import '../../../../../core/utils/date_extensions.dart';
import '../../cubit/reports_cubit.dart';
import '../../cubit/reports_state.dart';

class PeriodSelector extends StatelessWidget {
  const PeriodSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        final selectedDate = state.selectedDate;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(22.r),
            splashColor: AppColors.primaryColor.withValues(alpha: 0.08),
            highlightColor: Colors.transparent,
            onTap: () {
              showCustomDatePicker(
                context: context,
                controller: TextEditingController(),
                title: 'Select Period',
                showBlur: true,
                isMonthYearOnly: true,
                initialDateIso: selectedDate.toIso8601String(),
                onDateSelected: (date) {
                  context.read<ReportsCubit>().changeDate(DateTime.parse(date));
                },
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22.r),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white.withValues(alpha: 0.07), Colors.white.withValues(alpha: 0.03)],
                ),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 18, offset: const Offset(0, 8))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 34.w,
                        height: 34.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryColor.withValues(alpha: 0.12),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppIcons.timer2,
                            width: 16.w,
                            height: 16.h,
                            colorFilter: const ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Period",
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize:11.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryTextColor,
                                height: 1,
                              ),
                            ),
                            Gap(4.h),
                            Text(
                              "${selectedDate.monthName} ${selectedDate.year}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.background2Color,
                                height: 1,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 30.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: Colors.white.withValues(alpha: 0.05),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppIcons.arrowDown,
                            width: 14.w,
                            height: 14.h,
                            colorFilter: const ColorFilter.mode(AppColors.background2Color, BlendMode.srcIn),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
