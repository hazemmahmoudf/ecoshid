// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';

enum AppLanguage { english, arabic }

class LanguageSelector extends StatelessWidget {
  final String title;
  final AppLanguage value;
  final AppLanguage selectedLanguage;
  final void Function(AppLanguage) onChanged;

  const LanguageSelector({
    super.key,
    required this.title,
    required this.value,
    required this.selectedLanguage,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onChanged(value);
      },
      child: Container(
        width: 141.w,
        height: 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: selectedLanguage == value
                ? AppColors.primaryColor
                : Colors.grey,
          ),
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
            Radio<AppLanguage>(
              value: value,
              groupValue: selectedLanguage,
              onChanged: (value) {
                HapticFeedback.lightImpact();
                onChanged(value!);
              },
              activeColor: AppColors.primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
