import 'package:auto_size_text/auto_size_text.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

 import '../../../../../core/utils/navigator_extentions.dart';

class HeaderForgot extends StatelessWidget {
  final String title;
  final String des;
  final void Function()? onTap;

  const HeaderForgot({
    super.key,
    required this.title,
    required this.des,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Gap(16.h),
        Row(
          children: [
            IconWidget(
              onTap: () {
               context.pop();
              },
              isDevice: false,
              icon: AppIcons.lightArrowLeft,
              borderRadius: 12,
              width: 20.w,
              height: 20.h,
            ),
            const Spacer(),
            Image.asset(AppImages.logo, width: 106.w),
          ],
        ),
        Gap(40.h),
        AutoSizeText(
          title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          maxLines: 2,
          minFontSize: 18,
          maxFontSize: 32,
          overflow: TextOverflow.ellipsis,
        ),        Gap(8.h),

            AutoSizeText(des, style: Theme.of(context).textTheme.bodySmall,maxLines: 2,
            overflow: TextOverflow.ellipsis,),

      ],
    );
  }
}
