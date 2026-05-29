import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

  

class FlowHeader extends StatelessWidget {
  final String title;
  final String des;
  final void Function()? onTap;

  const FlowHeader({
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
              width: 25.w,
              height: 25.h,
            ),
            const Spacer(),
            Image.asset(AppImages.logo, width: 106.w),
          ],
        ),
        Gap(20.h),

        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),        Gap(8.h),

            Text(des, style: Theme.of(context).textTheme.bodySmall,maxLines: 2,
            overflow: TextOverflow.ellipsis,),

      ],
    );
  }
}
