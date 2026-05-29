import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/routes.dart';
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
                top: 0.h,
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
                    context.push(Routes.adminCategories);
                    },
                    child: Text(
                      'Manage Categories',
                      style:Theme.of(context).textTheme.titleLarge
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    isActive: false,
                    borderWidth: 1,
                    color: AppColors.bgCardColor,
                    onPressed: () {
                      context.push(Routes.adminLocations);
                    },
                    child: Text(
                      'Manage Locations',
                        style:Theme.of(context).textTheme.titleLarge

                  ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    isActive: false,
                    borderWidth: 1,
                    color: AppColors.bgCardColor,
                    onPressed: () {
                    context.push(Routes.adminBadges);
                    },
                    child: Text(
                      'Manage Badges',
                        style:Theme.of(context).textTheme.titleLarge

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
