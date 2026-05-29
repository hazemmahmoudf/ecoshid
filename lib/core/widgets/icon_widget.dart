import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/networking/api_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_icons.dart';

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
    this.isLoading = false,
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
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = isDevice
        ? (isActive ? AppColors.primaryColor : AppColors.secondaryTextColor)
        : AppColors.background2Color;

    final Color glowColor = AppColors.primaryColor;

    final double glowOpacity = isDevice ? (isActive ? 0.35 : 0.18) : 0.0;

    final double glowRadius = isDevice ? (isActive ? 0.85 : 0.65) : 0.0;

    String effectiveIcon = icon.trim().isEmpty ? AppIcons.noIconCategory : icon;

    if (!effectiveIcon.startsWith('http') && !effectiveIcon.startsWith('assets/')) {
      effectiveIcon = ApiConstants.apiBaseUrl.replaceAll('api/', '') + effectiveIcon;
    }

    final double resWidth = width.w;
    final double resHeight = height.h;
    final double resPadding = padding.sp;
    final double resRadius = borderRadius.r;

    Widget content = Stack(
      alignment: Alignment.center,
      children: [
        if (isDevice && glowOpacity > 0)
          Container(
            width: resWidth + (resPadding * 2),
            height: resHeight + (resPadding * 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(resRadius),
              gradient: RadialGradient(
                center: Alignment.center,
                radius: glowRadius,
                colors: [
                  glowColor.withValues(alpha: glowOpacity),
                  glowColor.withValues(alpha: glowOpacity * 0.35),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
          ),

        Container(
          padding: EdgeInsets.all(resPadding),
          decoration: BoxDecoration(
            color: isDevice ? bgColor.withValues(alpha: 0.35) : Colors.transparent,
            borderRadius: BorderRadius.circular(resRadius),
            border: !isDevice ? Border.all(color: AppColors.labelsColor, width: 1.w) : null,
            boxShadow: isDevice
                ? [
                    isActive
                        ? BoxShadow(color: AppColors.primaryColor.withValues(alpha: 0.3), blurRadius: 10.r)
                        : BoxShadow(
                            color: AppColors.secondaryTextColor.withValues(alpha: 0.1),
                            blurRadius: 4.r,
                            offset: Offset(0, 5.r),
                          ),
                  ]
                : [],
          ),
          child: _buildSvgContent(effectiveIcon, iconColor, resWidth, resHeight),
        ),
      ],
    );

    if (isLoading) {
      return content
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .scale(begin: const Offset(1, 1), end: const Offset(0.92, 0.92), duration: 800.ms, curve: Curves.easeInOut)
          .blur(begin: const Offset(0, 0), end: const Offset(0.8, 0.8));
    }

    return GestureDetector(onTap: onTap, child: content);
  }

  Widget _buildSvgContent(String iconPath, Color iconColor, double finalWidth, double finalHeight) {
    if (iconPath.startsWith('http')) {
      return SvgPicture.network(
        iconPath,
        width: finalWidth,
        height: finalHeight,
        placeholderBuilder: (context) => SizedBox(
          width: finalWidth,
          height: finalHeight,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primaryColor)),
        ),
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconColor, finalWidth, finalHeight),
      );
    } else {
      return SvgPicture.asset(
        iconPath,
        width: finalWidth,
        height: finalHeight,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconColor, finalWidth, finalHeight),
      );
    }
  }

  Widget _buildFallbackIcon(Color iconColor, double finalWidth, double finalHeight) {
    return Icon(CupertinoIcons.photo_on_rectangle, color: iconColor, size: finalWidth);
  }
}
