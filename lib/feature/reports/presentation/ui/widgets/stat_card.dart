import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/helper/functions/box_decoation.dart';
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String iconPath;
  const StatCard({super.key, required this.label, required this.value, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final clampedScale = scaler.scale(1.0).clamp(1.0, 1.1);
    return Container(
      width: 160.w,
      padding: EdgeInsets.symmetric(vertical: 8.h,horizontal: 8.w),
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        isGradient: false,
      ).copyWith(
        color: AppColors.primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
      color: AppColors.borderLineColor,
            width: 0.3
      )
      ),
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(iconPath),
                 Flexible(
                   child: AutoSizeText(label,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                       fontSize: 14.sp.clamp(5, 14),
                        color: AppColors.secondaryTextColor
                    ),
                     textScaleFactor:clampedScale,
                    minFontSize: 8,
                    maxLines: 1,
                     overflow: TextOverflow.ellipsis,
                    ),
                 ),
                ],
              ),
              AutoSizeText(value,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.background2Color,
                  fontWeight: FontWeight.w700
              ),
                maxFontSize: 14,
                minFontSize: 5,
                maxLines: 1,
              )
            ],
          ),
        ],
      ),
    );
  }
}
