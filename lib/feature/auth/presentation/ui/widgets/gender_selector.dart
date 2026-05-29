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

  const GenderSelector({
    super.key,
    required this.title,
    required this.value,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedGender == value;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onChanged(value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 141.w,
        height: 50.h,
        decoration: BoxDecoration(
          color:
          Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.secondaryTextColor,
            width: isSelected ? 1.5.w : 1.w,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              value == Gender.male ? Icons.male_rounded : Icons.female_rounded,
              color: isSelected ? AppColors.primaryColor : AppColors.secondaryTextColor,
              size: 20.w,
            ),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? Colors.white : AppColors.secondaryTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}