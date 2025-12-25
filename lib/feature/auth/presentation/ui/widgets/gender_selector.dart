// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

 enum Gender { male, female }

class GenderSelector extends StatelessWidget {
  final String title;
  final Gender value;
  final Gender selectedGender;
  final void Function(Gender) onChanged;
  const GenderSelector({super.key, required this.title, required this.value, required this.selectedGender, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        HapticFeedback.lightImpact();
        return onChanged(value);},
      child: Container(
        width: 141.w,
        height: 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color:selectedGender==value? AppColors.primaryColor:Colors.grey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 16.sp,
                color: AppColors.secondaryTextColor,
              ),
            ),
              Radio<Gender>(value: value, groupValue: selectedGender,onChanged: (value){
                HapticFeedback.lightImpact();
                return onChanged(value!);},
            activeColor: AppColors.primaryColor,),
          ],
        ),
      ),
    );
  }
}
