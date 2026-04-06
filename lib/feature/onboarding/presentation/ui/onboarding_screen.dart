
import 'package:ecoshid/feature/onboarding/presentation/ui/widgets/app_page_indicator.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/widgets/custom_onboard_page.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/widgets/onboard_action_button.dart';
import 'package:ecoshid/feature/onboarding/presentation/ui/widgets/skip_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/widgets/app_background.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();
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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child:CustomOnboardPage(controller: controller)
                  ),
                  AppPageIndicator(controller: controller),
                  Gap(32.h),
                 OnboardActionButton(controller: controller),
                  Gap(50.h),
                ],
              ),
              const SkipButton()
            ],
          ),
        ),
      ),
    );
  }
}
