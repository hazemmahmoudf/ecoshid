import 'package:auto_size_text/auto_size_text.dart';
import 'package:bottom_picker/bottom_picker.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/helper/functions/box_decoation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class PeriodSelector extends StatefulWidget {
  const PeriodSelector({super.key});

  @override
  State<PeriodSelector> createState() => _PeriodSelectorState();
}

class _PeriodSelectorState extends State<PeriodSelector> {
  DateTime selectedDate = DateTime.now();

  void _openMonthYearPicker() {
    HapticFeedback.heavyImpact();
    BottomPicker.date(
      dateOrder: DatePickerDateOrder.dmy,
      initialDateTime: selectedDate,
      minDateTime: DateTime(2020),
      maxDateTime: DateTime(2050),
      displaySubmitButton: true,
      buttonContent: Row(
        children: [
          Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(50.r),border: Border.all(color: Colors.white,width: 2)),child: const Icon(Icons.check,size: 18,fontWeight: FontWeight.w700,),),
         Gap(3.w),
           AutoSizeText("Done",style: TextStyle(
            color: AppColors.background2Color,
            fontWeight: FontWeight.w700,
            fontSize: 14.sp,
          ),textAlign: TextAlign.center,
          textScaleFactor: 1.1,),
        ],
      ),
      buttonStyle: BoxDecoration(
          gradient:  const LinearGradient(
            colors: [AppColors.primaryColor, AppColors.kColor],
          ),
          borderRadius: BorderRadius.circular(12)
      ),
      dismissable: true,
      buttonSingleColor: AppColors.primaryColor,
      backgroundColor: Colors.black,
      pickerThemeData: CupertinoTextThemeData(
        textStyle: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700
        ),
      ),

      height: 300.h,
      gradientColors: [AppColors.primaryColor, AppColors.kColor],
      headerBuilder: (context) {
        return Container(
          padding: const EdgeInsets.all(0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryColor, AppColors.kColor],
            ),
            borderRadius: BorderRadius.circular(12)
          ),
          child:  Center(
            child: AutoSizeText(
              "Choose The Period",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                color: Colors.white,
              ),
              textScaleFactor: 1.2,
            ),
          ),
        );
      },
      onSubmit: (date) {
        if (date != null) {
          setState(() {
            selectedDate = DateTime(date.year, date.month, 1);
          });
        }
      },
      onChange: (v) {},
    ).show(context);
  }

  String _monthName(int month) {
    const months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: _openMonthYearPicker,
      child: Container(
        width: double.infinity,
        decoration: kBoxDecoration(
          hasBoxShadow: false,
          isGradient: false,
        ).copyWith(
          color: AppColors.primaryColor.withAlpha(25),
          border: Border.all(color: AppColors.borderLineColor),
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
              AutoSizeText(
                "${_monthName(selectedDate.month)} ${selectedDate.year}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                minFontSize: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
