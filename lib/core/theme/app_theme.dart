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

    // =========================
    // INPUT
    // =========================

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.backGroundColor,

      contentPadding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 14.w,
      ),

      suffixStyle: TextStyle(
        fontSize: 18.sp,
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

    // =========================
    // TEXT THEME
    // =========================

    textTheme: TextTheme(
      // DISPLAY

      displayLarge: TextStyle(
        fontSize: 32.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.15,
      ),

      displayMedium: TextStyle(
        fontSize: 28.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.15,
      ),

      displaySmall: TextStyle(
        fontSize: 24.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),

      // HEADLINES

      headlineLarge: TextStyle(
        fontSize: 22.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.25,
      ),

      headlineMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.25,
      ),

      headlineSmall: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.25,
      ),

      // TITLES

      titleLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),

      titleMedium: TextStyle(
        fontSize: 15.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),

      titleSmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.medium,
        color: AppColors.primaryTextColor,
        height: 1.3,
      ),

      // BODY

      bodyLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.primaryTextColor,
        height: 1.45,
      ),

      bodyMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.secondaryTextColor,
        height: 1.45,
      ),

      bodySmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.regular,
        color: AppColors.secondaryTextColor,
        height: 1.35,
      ),

      // LABELS

      labelLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),

      labelMedium: TextStyle(
        fontSize: 15.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),

      labelSmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),
    ),

    // =========================
    // APP BAR
    // =========================

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backGroundColor,

      elevation: 0,

      centerTitle: true,

      titleTextStyle: TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold,
        color: AppColors.primaryTextColor,
        height: 1.2,
      ),

      iconTheme: IconThemeData(
        color: AppColors.primaryTextColor,
        size: 22.sp,
      ),
    ),

    // =========================
    // BOTTOM NAVIGATION
    // =========================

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
        fontSize: 12.sp,
        fontWeight: AppFontWeight.semiBold,
      ),

      unselectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.medium,
      ),
    ),

    // =========================
    // SWITCH
    // =========================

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

    // =========================
    // CARD
    // =========================

    cardTheme: CardThemeData(
      color: AppColors.bgCardColor,

      elevation: 0,

      margin: EdgeInsets.zero,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
    ),

    // =========================
    // DIVIDER
    // =========================

    dividerTheme: DividerThemeData(
      color: AppColors.lineColor.withValues(alpha: 0.5),
      thickness: 1.w,
      space: 1.h,
    ),
  );
}