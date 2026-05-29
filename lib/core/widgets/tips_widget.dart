import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

class TipsWidget extends StatefulWidget {
  const TipsWidget({super.key, this.messageRecommendation});
  final String? messageRecommendation;

  @override
  State<TipsWidget> createState() => _TipsWidgetState();
}

class _TipsWidgetState extends State<TipsWidget> {
  bool _isExpanded = false;
  late final String fullText;
  late final bool isComplex;

  @override
  void initState() {
    super.initState();
    final rawText = widget.messageRecommendation ?? 'Turning off unused devices can help reduce your total energy cost.';
    fullText = rawText.trim();

    isComplex = fullText.contains('|') || fullText.contains('\n') || fullText.length > 80;
  }

  void _toggle() {
    if (!isComplex) return;
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: _isExpanded ? const Color(0xFF1A1A1A) : const Color(0xFF141414),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: _isExpanded ? AppColors.primaryColor.withValues(alpha: 0.2) :AppColors.background2Color.withValues(alpha:0.06),
          width: 1.2,
        ),
        boxShadow: _isExpanded ? [BoxShadow(color:AppColors.backGroundColor.withValues(alpha:0.3), blurRadius: 15, offset: const Offset(0, 6))] : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: _toggle,
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(color: AppColors.primaryColor.withValues(alpha:0.1), shape: BoxShape.circle),
                      child: SvgPicture.asset(AppIcons.lamp, width: 18.w, height:18.h, colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn)),
                    ),
                    Gap(12.w),
                    Expanded(
                      child: Text(
                        _isExpanded ? 'AI Analysis' : 'AI Tip',
                        style: TextStyle(color: AppColors.background2Color, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (isComplex)
                      AnimatedRotation(
                        turns: _isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primaryColor, size: 24.sp),
                      ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Text(
                      fullText.split('\n').first.replaceAll(RegExp(r'[*_#<br>]'), ''),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.background2Color.withValues(alpha: 0.6), fontSize: 12.sp),
                    ),
                  ),
                  secondChild: Column(
                    children: [
                      Gap(12.h),
                      Divider(color: AppColors.background2Color.withValues(alpha: 0.08)),
                      Gap(8.h),
                      MarkdownBody(
                        data: fullText,
                        styleSheet: MarkdownStyleSheet(
                          p: TextStyle(color: AppColors.background2Color.withValues(alpha:0.85), height: 1.6, fontSize:12.sp),
                          strong: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.w600),
                          listBullet: TextStyle(color: AppColors.primaryColor, fontSize:14.sp),
                          tableHead: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize:12.sp),
                          tableBody: TextStyle(color: Colors.white70, fontSize: 11.sp),
                          tableCellsPadding: EdgeInsets.all(4.sp),
                        ),
                      ),
                    ],
                  ),
                  crossFadeState: _isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}