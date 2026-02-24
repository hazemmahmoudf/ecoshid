import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../constants/app_colors.dart';

class TextLoading {

  static Widget buildSkeleton({required double width, required double height}) {
    return Shimmer.fromColors(
      baseColor: AppColors.bgCardColor.withValues(alpha: 0.4),
      highlightColor: AppColors.bgCardColor.withValues(alpha: 0.1),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.r),
        ),
      ),
    );
  }
}