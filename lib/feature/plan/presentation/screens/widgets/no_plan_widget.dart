import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routing/app_router.dart';


class NoPlanWidget extends StatelessWidget {
  const NoPlanWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                  'Add New Plan',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
