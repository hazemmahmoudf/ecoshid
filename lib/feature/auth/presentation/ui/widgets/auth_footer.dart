import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';
 
class AuthFooter extends StatelessWidget {
  final bool isShow;
  final String subtext;
  final String text;
  final void Function()? onTap;
  const AuthFooter({super.key, required this.isShow, required this.subtext, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return  AnimatedOpacity(
      opacity: isShow? 1 : 0,
      duration: Duration(milliseconds: 50),
      child: IgnorePointer(
        ignoring: !isShow,
        child: Container(
          padding: EdgeInsets.only(bottom: 26.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(subtext,style: Theme.of(context).textTheme.bodySmall,),
              Gap(4.w),
              GestureDetector(
                onTap:onTap ,
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 18.sp,
                      decorationColor: AppColors.primaryColor,
                      color: AppColors.primaryColor,
                      decoration: TextDecoration.underline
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
