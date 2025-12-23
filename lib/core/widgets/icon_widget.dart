
// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconWidget extends StatelessWidget {
  const IconWidget({
    super.key,
    required this.icon,
    required this.borderRadius,
    required this.width,
    required this.height,
    this.onTap,
    this.isActive = false,
    this.isDevice = true,
    this.padding = 8,
    this.bgColor = AppColors.bgCardColor,
  });

  final String icon;
  final double borderRadius;
  final double width;
  final double height;
  final VoidCallback? onTap;
  final bool isActive;
  final bool isDevice;
  final Color bgColor;
  final double padding;

  @override
  Widget build(BuildContext context) {
    // ألوان حسب نفس منطقك
    final Color iconColor = isDevice
        ? (isActive ? AppColors.primaryColor : AppColors.secondaryTextColor)
        : AppColors.background2Color;

    final Color glowColor = AppColors.primaryColor;

    // قوة التوهّج حسب الحالة
    final double glowOpacity = isDevice
        ? (isActive ? 0.35 : 0.18)   // أقوى لما Active
        : 0.0;                       // بدون توهّج لو مش Device

    final double glowRadius = isDevice
        ? (isActive ? 0.85 : 0.65)   // مدى الانتشار
        : 0.0;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ===== طبقة التوهّج الشعاعي (Glow) =====
          // تظهر فقط لما isDevice = true
          if (isDevice && glowOpacity > 0)
            Container(
              // نخلي حجم التوهّج أكبر شوية من الحاوية الأساسية
              width: (width + padding * 2).w,
              height: (height + padding * 2).h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius.r),
                // نستخدم RadialGradient لإعطاء هالة ناعمة حول المركز
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: glowRadius, // مدى الانتشار
                  colors: [
                    glowColor.withOpacity(glowOpacity), // قريب من المركز
                    glowColor.withOpacity(glowOpacity * 0.35), // أضعف
                    Colors.transparent, // ذوبان للخارج
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),

          // ===== الحاوية الأصلية (نفس اللوجيك بتاعك) =====
          Container(
            padding: EdgeInsets.all(padding.w),
            decoration: BoxDecoration(
              color: isDevice? bgColor.withOpacity(0.35) :AppColors.borderLineColor.withOpacity(0.02),
              borderRadius: BorderRadius.circular(borderRadius.r),
              border: !isDevice
                  ? Border.all(
                      color: AppColors.secondaryTextColor,
                      width: 1.w,
                    )
                  : null,
            //  نفس الـ boxShadow بتاعك بدون تغيير
              boxShadow: isDevice
                  ? [
                      isActive
                          ? BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              blurRadius: 10.r,
                              //offset: Offset(5, 5),
                            )
                          : BoxShadow(
                              color:
                                  AppColors.secondaryTextColor.withOpacity(0.1),
                              blurRadius: 4.r,
                              offset: Offset(0, 5.h),
                            ),
                    ]
                  : [],
            ),
            child: SvgPicture.asset(
              icon,
              width: width.w,
              height: height.h,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }
}
