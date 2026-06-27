import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../feature/plan/data/models/current_plan_response.dart';
import '../constants/app_icons.dart';
import '../routing/routes.dart';
import 'icon_widget.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.label,
    this.showBackIcon = true,
    this.isDevices = false,
    this.onTap,
    this.isPlanScreen = false,
    this.planResponse,
  });

  final String label;
  final bool showBackIcon;
  final bool isDevices;
  final VoidCallback? onTap;
  final bool isPlanScreen;
  final CurrentPlanResponse? planResponse;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: Row(
        children: [
          if (showBackIcon)
            IconWidget(
              onTap: () {
                if (GoRouter.of(context).canPop()) {
                  GoRouter.of(context).pop();
                } else {
                  GoRouter.of(context).go(Routes.mainLayout);
                }
              },
              isDevice: false,
              icon: AppIcons.lightArrowLeft,
              borderRadius: 10,
              width: 20,
              height: 20,
              padding: 10,
            )
          else
            Gap(40.w),

          Expanded(
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium
              ),
            ),
          ),

          if (isDevices || isPlanScreen)
            GestureDetector(
              onTap: () {
                if (isPlanScreen) {
                  context.push(
                    Routes.addPlan,
                    extra: planResponse,
                  );
                } else {
                  context.push(
                    '${Routes.mainLayout}${Routes.addNewDevice}',
                  );
                }
              },
              child: Container(
                width: 40.w,
                height: 40.h,
                decoration: const BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  size: 26.sp,
                  color: Colors.white,
                ),
              ),
            )
          else
            Gap( 40.w),
        ],
      ),
    );
  }
}