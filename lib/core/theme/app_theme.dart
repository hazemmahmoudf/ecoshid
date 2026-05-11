import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_font_weight.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    fontFamily: 'Poppins',
    useMaterial3: true,
    brightness: Brightness.dark,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    scaffoldBackgroundColor: AppColors.backGroundColor,
    inputDecorationTheme: InputDecorationTheme(
      suffixStyle: TextStyle(
        fontSize: 20.sp,
        color: AppColors.secondaryTextColor,
      ),
      filled: true,
      fillColor: AppColors.backGroundColor,
      contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 14.w),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: AppColors.lineColor, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1.8),
      ),
      hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.secondaryTextColor),
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.primaryTextColor,
        fontSize: 24.sp,
        fontWeight: AppFontWeight.bold, // w700
      ),
      headlineMedium: TextStyle(
        color: AppColors.primaryTextColor,
        fontSize: 20.sp,
        fontWeight: AppFontWeight.semiBold, // w600
      ),
      headlineSmall: TextStyle(
        color: AppColors.primaryTextColor,
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold, // w600
      ),
      titleMedium: TextStyle(
        color: AppColors.primaryTextColor,
        fontSize: 16.sp,
        fontWeight: AppFontWeight.bold, // w700
      ),
      bodyLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.regular, // w400
        color: AppColors.primaryTextColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular, // w400
        color: AppColors.secondaryTextColor,
      ),
      bodySmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.regular, // w400
        color: AppColors.secondaryTextColor,
      ),
      labelLarge: TextStyle(
        fontSize: 20.sp,
        fontWeight: AppFontWeight.semiBold, // w600
        color: AppColors.primaryTextColor,
      ),
      labelMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.regular, // w400
        color: AppColors.primaryTextColor,
      ),
      labelSmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.semiBold, // w600
        color: AppColors.primaryTextColor,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.bgCardColor,
      unselectedIconTheme: IconThemeData(
        color: AppColors.secondaryTextColor,
        size: 20.sp,
      ),
      selectedIconTheme: IconThemeData(
        color: AppColors.primaryColor,
        size: 20.sp,
      ),
      selectedLabelStyle: TextStyle(
        color: AppColors.primaryColor,
        fontSize: 12.sp,
      ),
      unselectedLabelStyle: TextStyle(
        color: AppColors.secondaryTextColor,
        fontSize: 12.sp,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return AppColors.secondaryTextColor;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.white;
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.transparent;
      }),
      materialTapTargetSize: MaterialTapTargetSize.padded,
    ),
  );
}
