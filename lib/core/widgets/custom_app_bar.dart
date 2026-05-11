import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../feature/plan/data/models/current_plan_response.dart';
import '../constants/app_icons.dart';
import 'icon_widget.dart';



class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    required this.label,
    super.key,
    this.showBackIcon = true,
    this.isDevices = false, this.onTap,
    this.isPlanScreen = false,
    this.planResponse,
  });

  final String label;
  final bool showBackIcon;
  final bool isDevices;
  final void Function()? onTap;
  final bool isPlanScreen;
  final CurrentPlanResponse? planResponse;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kToolbarHeight,
      alignment: Alignment.center,
      child: Row(
        children: [
          /// Back Icon
          if (showBackIcon)
            IconWidget(
              onTap: () {
                if (GoRouter.of(context).canPop()) {
                  GoRouter.of(context).pop();
                } else {
                  GoRouter.of(context).go(AppRouter.kMainLayout);
                }
              },
              isDevice: false,
              icon: AppIcons.lightArrowLeft,
              borderRadius: 12,
              width: 25,
              height: 25,
            )
          else
            SizedBox(width: 36.w),

          /// Title
          Expanded(
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),

          /// Add Button
          if (isDevices || isPlanScreen==true)
            GestureDetector(
              onTap: () {
                isPlanScreen==true? context.push(AppRouter.kAddPlan,extra:planResponse ):
                context.push('${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}');
              },
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: const BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  size: 35.sp,
                  color: Colors.white,
                ),
              ),
            )
          else
            SizedBox(width: 40.w),
        ],
      ),
    );
  }
}