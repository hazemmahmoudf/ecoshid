// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../helper/functions/box_decoation.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class TipsWidget extends StatefulWidget {
  const TipsWidget({super.key, this.messageRecommendation});
  final String? messageRecommendation;

  @override
  State<TipsWidget> createState() => _TipsWidgetState();
}

class _TipsWidgetState extends State<TipsWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final fullText = (widget.messageRecommendation ??
        'Ai Tip: Turning off unused devices can help reduce your total energy cost.')
        .replaceAll(r'\n', '\n');

    final shortText = fullText.length > 200
        ? '${fullText.substring(0, 150)}...'
        : fullText;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 18.h),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
      decoration: kBoxDecoration(
        hasBoxShadow: false,
        backgroundColor: AppColors.bgCardColor,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42.w,
            height: 42.h,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.kColor,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: SvgPicture.asset(
              AppIcons.lamp,
// <<<<<<< HEAD
              width: 35.w,
              height: 35.h,
// =======
// >>>>>>> test
              color: AppColors.secondaryColorLight,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MarkdownBody(
                  data: isExpanded ? fullText : shortText,
                  shrinkWrap: true,
                  styleSheet: MarkdownStyleSheet(
                    p: Theme.of(context).textTheme.bodySmall!,
                  ),
                ),

                if (fullText.length > 300)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: Text(
                        isExpanded ? 'Show less' : 'Read more',
                        style: TextStyle(
                          color: AppColors.kColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

