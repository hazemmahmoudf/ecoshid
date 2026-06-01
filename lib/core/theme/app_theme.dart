import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_font_weight.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    fontFamily: 'Poppins',
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backGroundColor,

    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.backGroundColor,
      contentPadding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 14.w,
      ),
      suffixStyle: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.medium,
        color: AppColors.secondaryTextColor,
      ),
      hintStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.secondaryTextColor,
        height: 1.4,
      ),
      labelStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.medium,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      errorStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.medium,
        color: AppColors.errorColor,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.lineColor.withValues(alpha: 0.6),
          width: 1.2.w,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.primaryColor,
          width: 1.5.w,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.errorColor,
          width: 1.3.w,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: AppColors.errorColor,
          width: 1.5.w,
        ),
      ),
    ),

    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 30.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      displayMedium: TextStyle(
        fontSize: 26.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      displaySmall: TextStyle(
        fontSize: 22.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      headlineLarge: TextStyle(
        fontSize: 20.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      headlineSmall: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      titleLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      titleSmall: TextStyle(
        fontSize: 13.sp,
        fontWeight: AppFontWeight.medium,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.primaryTextColor,
        height: 1.4,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.secondaryTextColor,
        height: 1.4,
      ),
      bodySmall: TextStyle(
        fontSize: 11.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.secondaryTextColor,
        height: 1.3,
      ),
      labelLarge: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      labelMedium: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      labelSmall: TextStyle(
        fontSize: 10.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backGroundColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
      iconTheme: IconThemeData(
        color: AppColors.primaryTextColor,
        size: 22.sp,
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.bgCardColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.secondaryTextColor,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedIconTheme: IconThemeData(
        color: AppColors.primaryColor,
        size: 22.sp,
      ),
      unselectedIconTheme: IconThemeData(
        color: AppColors.secondaryTextColor,
        size: 20.sp,
      ),
      selectedLabelStyle: TextStyle(
        fontSize: 11.sp,
        fontWeight: AppFontWeight.semiBold,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 11.sp,
        fontWeight: AppFontWeight.medium,
      ),
    ),

    switchTheme: SwitchThemeData(
      materialTapTargetSize: MaterialTapTargetSize.padded,
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return AppColors.secondaryTextColor;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.white;
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.transparent;
      }),
    ),

    cardTheme: CardThemeData(
      color: AppColors.bgCardColor,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
    ),

    dividerTheme: DividerThemeData(
      color: AppColors.lineColor.withValues(alpha: 0.5),
      thickness: 1.w,
      space: 1.h,
    ),
  );
}