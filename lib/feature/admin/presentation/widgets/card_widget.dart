import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import 'circle_icon_widget.dart';

class CardWidget extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback? onTap;

  const CardWidget({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        height: 64.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.bgCardColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            CircularIconWidget(
              icon: icon,
              iconSize: 30,
              isActive: true,
            ),
            Expanded(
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