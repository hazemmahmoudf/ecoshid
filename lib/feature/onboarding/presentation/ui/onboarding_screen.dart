import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/widgets/app_background.dart';
import 'widgets/app_page_indicator.dart';
import 'widgets/custom_onboard_page.dart';
import 'widgets/onboard_action_button.dart';
import 'widgets/skip_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: CustomOnboardPage(controller: controller),
                    ),

                    AppPageIndicator(controller: controller),

                    Gap(16.h),

                    OnboardActionButton(controller: controller),

                    Gap(20.h),
                  ],
                ),

                const SkipButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}