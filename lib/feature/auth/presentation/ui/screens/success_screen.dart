import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(child: SafeArea(
        child: Column(
          children: [
            Gap(193.h),
          Center(child: Image.asset(AppImages.checkMarkSuccess)),
            Gap(28.h),
            Text("Success!",style: Theme.of(context).textTheme.headlineLarge,),
            Gap(8.h),
            Text("Your password  has been created.",style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
      )),
    );
  }
}
