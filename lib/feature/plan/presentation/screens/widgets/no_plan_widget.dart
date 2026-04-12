import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';


class NoPlanWidget extends StatelessWidget {
  final Widget appBar;
  final bool isCompact;

  const NoPlanWidget({
    super.key,
    this.appBar = const SizedBox.shrink(),
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isCompact) {
      // Compact version for Home screen
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E5E5).withValues(alpha: 0.1),
            width: 0.1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.plan,
                height: 120.h,
                width: 120.w,
              ),
              SizedBox(height: 12.h),
              Text(
                'No Plan Available',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 8.h),
              Text(
                'Set up your energy plan to track usage',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[400],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              CustomButton(
                onPressed: () {
                  context.push(AppRouter.kAddPlan);
                },
                child: Text(
                  'Add Plan',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Full-size version for Plan screen
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          appBar,
          Center(
            child: Column(
              children: [
                Image.asset(
                  AppImages.plan,
                  height: 300.h,
                  width: 300.w,
                ),
                SizedBox(height: 24.h),
                Text(
                  'No plan available',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  onPressed: () {
                    context.push('${AppRouter.kMainLayout}${AppRouter.kAddPlan}');
                  },
                  child: Text(
                    'Add Plan',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
