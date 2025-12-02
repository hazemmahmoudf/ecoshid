import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backGroundColor,
    inputDecorationTheme: InputDecorationTheme(

      suffixStyle: TextStyle(
        fontSize: 20.sp,
        color: AppColors.secondaryTextColor
      ),
      filled: true,
      fillColor: AppColors.backGroundColor,

      contentPadding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 14.w,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(
          color: AppColors.lineColor,
          width: 1.2,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(
          color: AppColors.primaryColor,
          width: 1.8,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(
          color: AppColors.errorColor,
          width: 1.5,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(
          color: AppColors.errorColor,
          width: 1.8,
        ),
      ),
      hintStyle: TextStyle(
        fontSize: 14,
        color: AppColors.secondaryTextColor,
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryTextColor,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryTextColor,
      ),
      bodyLarge: GoogleFonts.poppins(
      fontSize: 18.sp,
      color: AppColors.primaryTextColor,
    ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 16.sp,
        color: AppColors.secondaryTextColor,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 14.sp,
        color: AppColors.secondaryTextColor,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryTextColor,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 18.sp,
        color: AppColors.primaryTextColor,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryTextColor,
      ),
    ),
      bottomNavigationBarTheme:BottomNavigationBarThemeData(
        backgroundColor:AppColors.bgCardColor,
       unselectedIconTheme: IconThemeData(
          color: AppColors.secondaryTextColor,
          size: 20.sp,
        ),
        selectedIconTheme: IconThemeData(
          color: AppColors.primaryColor,
          size: 20.sp
        ),
        selectedLabelStyle: TextStyle(
          color: AppColors.primaryColor,
          fontSize: 12.sp
        ),unselectedLabelStyle: TextStyle(
          color: AppColors.secondaryTextColor,
          fontSize: 12.sp
        )
      ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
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
    )


  );
}
