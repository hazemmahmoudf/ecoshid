import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
class PeriodSelector extends StatefulWidget {
  const PeriodSelector({super.key});

  @override
  State<PeriodSelector> createState() => _PeriodSelectorState();
}

class _PeriodSelectorState extends State<PeriodSelector> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2050),
          builder: (context,child){
            return Theme(data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.dark(
                primary: AppColors.primaryColor,
                onPrimary: Colors.white,
                onSurface: Colors.white,
              ), dialogTheme: DialogThemeData(backgroundColor: Colors.white),
            ), child: child!);
          }
        );

        if (date != null) {
          setState(() {
            selectedDate = date;
          });
        }
      },
      child: Container(
        height: 75.h,
        width: double.infinity,
        decoration: kBoxDecoration(
          hasBoxShadow: false,
          isGradient: false,
        ).copyWith(
          color: AppColors.primaryColor.withValues(alpha: 0.1),
          border: Border.all(
            color: AppColors.borderLineColor
          )
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppIcons.timer2),
                  const SizedBox(width: 6),
                  const Text("Period :", style: TextStyle(color: Colors.white70)),
                  Spacer(),
                  SvgPicture.asset(AppIcons.arrowDown,colorFilter: ColorFilter.mode(AppColors.background2Color,  BlendMode.srcIn,),)
                ],
              ),
              Text(
                "${_monthName(selectedDate.month)} ${selectedDate.year}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  String _monthName(int m) {
    const months = [
      "January","February","March","April","May","June",
      "July","August","September","October","November","December"
    ];
    return months[m - 1];
  }
}
