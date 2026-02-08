import 'package:auto_size_text/auto_size_text.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/helper/functions/box_decoation.dart';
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
          minYear: 2000,
          maxYear: 2090,

          primaryColor: AppColors.kColor,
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
        decoration: kBoxDecoration(
          hasBoxShadow: false,
          isGradient: false,
        ).copyWith(
            color: AppColors.primaryColor.withAlpha(25),
            border: Border.all(color: AppColors.borderLineColor, width: 0.3),
            borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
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
                  return AutoSizeText(
                    "${selectedDate.monthName} ${selectedDate.year}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    minFontSize: 10,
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
