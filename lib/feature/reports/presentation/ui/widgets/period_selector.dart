import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../../core/utils/date_extensions.dart';
import '../../cubit/reports_cubit.dart';
import '../../cubit/reports_state.dart';
import 'open_elegant_bottom_sheet.dart';


class PeriodSelector extends StatelessWidget {
  const PeriodSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: () {
        ElegantMonthYearPicker.show(
          context,
          initialDate: DateTime.now(),
          minYear: 2026,
          maxYear: 2090,

          primaryColor: AppColors.secondaryColor,
          selectedItemColor: AppColors.kColor,
          textColor: AppColors.background2Color,
          unselectedTextColor: AppColors.secondaryTextColor,
          borderRadius: 10.r,
          heightFactor: 0.40,
          // جرب بين 0.5 - 0.6
          titleFontSize: 16.sp,
          itemFontSize: 13.sp,
          buttonFontSize: 14.sp,
          buttonHeight: 35.h,

          onDateSelected: (date) {
            context.read<ReportsCubit>().changeDate(date);
          },
          backgroundStartColor: AppColors.kColor,
          backgroundEndColor: AppColors.backGroundColor,
        );
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding:  EdgeInsets.all(10.r),
          child: Column(
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppIcons.timer2),
                  const SizedBox(width: 6),
                  const Text(
                    "Period:",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const Spacer(),
                  SvgPicture.asset(
                    AppIcons.arrowDown,
                    colorFilter: const ColorFilter.mode(
                      AppColors.background2Color,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
              const Gap(4),
              BlocBuilder<ReportsCubit, ReportsState>(
                builder: (context, state) {
                  DateTime selectedDate = state.selectedDate;
                  return Text(
                    "${selectedDate.monthName} ${selectedDate.year}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),

                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
