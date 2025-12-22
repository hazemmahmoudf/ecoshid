import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../core/constants/app_colors.dart';
class AppPageIndicator extends StatelessWidget {

  final PageController controller;

  const AppPageIndicator({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SmoothPageIndicator(
        controller: controller, // PageController
        count: 3,
        effect: ExpandingDotsEffect(
          expansionFactor: 3,
          dotHeight: 12.h,
          dotWidth: 12.w,
          activeDotColor: AppColors.primaryColor,
        ),
        onDotClicked: (index) {},
      ),
    );
  }
}
