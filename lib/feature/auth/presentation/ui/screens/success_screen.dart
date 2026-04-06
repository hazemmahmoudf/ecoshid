// ignore_for_file: use_build_context_synchronously
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/routing/app_router.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Gap(50.h),
              Lottie.asset("assets/lottie/Checked.json"),
              Gap(28.h),
              Text(
                "Success!",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              Gap(8.h),
              Text(
                "Your account has been created successfully.",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Gap(100.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomButton(
                  onPressed: () {
                    // الانتقال للرئيسية مع تمرير رسالة النجاح
                    context.go(
                      AppRouter.kMainLayout,
                      extra: {
                        'initialIndex': 0, 
                        'fromLogin': true, 
                        'isNewUser': true,
                        'message': 'Account created successfully!' // الرسالة هنا
                      },
                    );
                  },
                  child: Text(
                    "Continue",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
