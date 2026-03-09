import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/app_router.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/admin/presentation/widgets/admin_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeAdminBody extends StatelessWidget {
  const HomeAdminBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 40.h,
                left: 16.w,
                right: 16.w,
              ),
              child: Column(
                children: [
                  const AdminAppbar(text: 'Admin Panel', isHome: true),
                  SizedBox(height: 40.h),
                  CustomButton(
                    isActive: false,
                    borderWidth: 1,
                    color: AppColors.bgCardColor,
                    onPressed: () {
                    context.push(AppRouter.kAdminCategories);
                    },
                    child: Text(
                      'Manage Categories',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    isActive: false,
                    borderWidth: 1,
                    color: AppColors.bgCardColor,
                    onPressed: () {
                      context.push(AppRouter.kAdminLocations);
                    },
                    child: Text(
                      'Manage Locations',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    isActive: false,
                    borderWidth: 1,
                    color: AppColors.bgCardColor,
                    onPressed: () {
                    context.push(AppRouter.kAdminBadges);
                    },
                    child: Text(
                      'Manage Badges',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
