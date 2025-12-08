import 'package:ecoshid/core/constants/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HeaderForgot extends StatelessWidget {
  final String title;
  final String des;
  final void Function()? onTap;

  const HeaderForgot({super.key, required this.title, required this.des, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Gap(34.h),
        Row(
          children: [

            GestureDetector(
                onTap: onTap,
                child: Image.asset(AppImages.arrowIcon,height: 38.h,)),
            Spacer(),
            Image.asset(AppImages.logo,width:106.w ,)
          ],
        ),
        Gap(40.h),
        Text(title,style: Theme.of(context).textTheme.headlineMedium,),
        Gap(8.h),
        Text(des,
          style: Theme.of(context).textTheme.bodySmall,)

      ],
    );
  }
}
