// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class TipsWidget extends StatefulWidget {
  const TipsWidget({super.key, this.messageRecommendation});
  final String? messageRecommendation;

  @override
  State<TipsWidget> createState() => _TipsWidgetState();
}

class _TipsWidgetState extends State<TipsWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    // تجهيز النص وتنظيفه
    final String fullText = (widget.messageRecommendation ??
        'AI Insight: No recommendations available. We are currently analyzing your device performance.')
        .replaceAll(r'\n', '\n')
        .trim();

    // التحقق لو النص طويل محتاج More/Less
    final bool isLongText = fullText.length > 160;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 12.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.bgCardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withOpacity(0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: AI Badge
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 10.h),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: SvgPicture.asset(
                    AppIcons.lamp,
                    width: 20.w,
                    height: 20.h,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'AI Smart Analysis',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15.sp,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          // Content Section (Markdown)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MarkdownBody(
              data: _isExpanded
                  ? fullText
                  : (isLongText ? '${fullText.substring(0, 140).trim()}...' : fullText),
              styleSheet: MarkdownStyleSheet(
                p: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  height: 1.6,
                  fontSize: 13.sp,
                ),
                strong: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
                listBullet: const TextStyle(
                  color: AppColors.primaryColor,
                ),
                // تنسيق الجداول المتاح في هذه النسخة
                tableBorder: TableBorder.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
                tableHead: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
                tableCellsPadding: EdgeInsets.all(8.w),
                tableBody: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),

          // Action: Read More / Less Button
          if (isLongText)
            Padding(
              padding: EdgeInsets.all(12.w),
              child: InkWell(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _isExpanded ? 'Show less' : 'Read more',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                      Icon(
                        _isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppColors.primaryColor,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
