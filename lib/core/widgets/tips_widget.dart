import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import '../constants/app_icons.dart';

class TipsWidget extends StatefulWidget {
  const TipsWidget({super.key, this.messageRecommendation});
  final String? messageRecommendation;

  @override
  State<TipsWidget> createState() => _TipsWidgetState();
}

class _TipsWidgetState extends State<TipsWidget> {
  bool _isExpanded = false;
  late final String rawText;

  @override
  void initState() {
    super.initState();
    rawText = widget.messageRecommendation ??
        'Turning off unused devices can help reduce your total energy cost.\n\n| Benefit | Impact |\n| :--- | :--- |\n| Cost | High |\n| Effort | Low |';
  }

  String _getCleanedText(String text) {
    return text
        .replaceAll(RegExp(r'[*#_~`>|]'), '') 
        .split('\n')
        .firstWhere((line) => line.trim().isNotEmpty, orElse: () => '')
        .trim();
  }

  void _toggle() => setState(() => _isExpanded = !_isExpanded);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
      decoration: BoxDecoration(
        color: _isExpanded ? const Color(0xff1A1A1A) : const Color(0xff121212),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _isExpanded
              ? Colors.white.withValues(alpha: .12)
              : Colors.white.withValues(alpha: .05),
          width: 0.8,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: _toggle,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                AnimatedCrossFade(
                  duration: const Duration(milliseconds: 250),
                  crossFadeState: _isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  firstChild: Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      _getCleanedText(rawText),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: .4),
                        fontSize: 10.sp,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ),
                  secondChild: _buildMarkdownContent(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(5.r),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .06),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: SvgPicture.asset(
            AppIcons.lamp,
            width: 12.w,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        Gap(10.w),
        Text(
          "AI INSIGHT",
          style: TextStyle(
            color: Colors.white.withValues(alpha: .9),
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
        const Spacer(),
        AnimatedRotation(
          duration: const Duration(milliseconds: 300),
          turns: _isExpanded ? 0.5 : 0,
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white54,
            size: 18.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildMarkdownContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(10.h),
        Divider(color: Colors.white.withValues(alpha: .05), height: 1),
        Gap(10.h),
        MarkdownBody(
          data: rawText,
          styleSheet: MarkdownStyleSheet(
            p: TextStyle(
              color: Colors.white.withValues(alpha: .7),
              fontSize: 10.5.sp,
              height: 1.4,
            ),
            strong: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            tableBody: TextStyle(
              color: Colors.white.withValues(alpha: .6),
              fontSize: 9.sp,
            ),
            tableHead:  TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 9.sp,
            ),
            tableBorder: TableBorder.all(
              color: Colors.white.withValues(alpha: .08),
              width: 0.5,
            ),
            tableCellsPadding: EdgeInsets.all(4.r),
            listBullet:  TextStyle(
              color: Colors.white70,
              fontSize: 10.sp,
            ),
          ),
        ),
      ],
    );
  }
}
