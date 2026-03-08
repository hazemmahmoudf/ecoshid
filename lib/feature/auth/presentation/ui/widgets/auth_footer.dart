import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_colors.dart';

class AuthFooter extends StatelessWidget {
  final bool isShow;
  final String subtext;
  final String text;
  final void Function()? onTap;
  const AuthFooter({
    super.key,
    required this.isShow,
    required this.subtext,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isShow ? 1 : 0,
      duration: const Duration(milliseconds: 50),
      child: IgnorePointer(
        ignoring: !isShow,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.transparent,
            // border: Border(
            //   top: BorderSide(color: AppColors.borderLineColor, width: 0.2),
            // ),
          ),
          padding: EdgeInsets.only(
            bottom: 20.h,
            right: 10.w,
            left: 10.w,
            top: 10.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                flex: 5,
                child: AutoSizeText(
                  subtext,
                  style: Theme.of(context).textTheme.bodySmall,
                  minFontSize: 10,
                  maxFontSize: 18,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Gap(4.w),
              Flexible(
                flex: 2,
                child: GestureDetector(
                  onTap: onTap,
                  child: AutoSizeText(
                    text,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 18,
                      decorationColor: AppColors.primaryColor,
                      color: AppColors.primaryColor,
                      decoration: TextDecoration.underline,
                    ),
                    minFontSize: 10,
                    maxFontSize: 18,
                    overflow: TextOverflow.ellipsis,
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
