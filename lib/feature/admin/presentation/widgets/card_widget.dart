import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import 'circle_icon_widget.dart';

class CardWidget extends StatelessWidget {
  final String title;
  final String? description;
  final String icon;
  final VoidCallback? onTap;
  final bool isBadge;

  const CardWidget({
    super.key,
    required this.title,
    required this.icon,
    this.isBadge = false,
    this.onTap,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.bgCardColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            CircularIconWidget(icon: icon, iconSize: 30, isActive: true),
            if (isBadge) SizedBox(width: 16.w),
            isBadge
                ? Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        if (description != null)
                          Text(
                            description!,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white70,
                            ),
                          ),
                      ],
                    ),
                  )
                : Expanded(
                    child: Center(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
