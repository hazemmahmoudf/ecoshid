import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ToggleSwitch extends StatelessWidget {
  const ToggleSwitch({
    super.key,
    this.isOn = false,
    this.onChanged,
    this.hasText = true,
    this.isLoading = false,
  });

  final bool isOn;
  final ValueChanged<bool>? onChanged;
  final bool hasText;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final double trackW = 44.r;
    final double trackH = 24.r;
    final double thumbSize = 18.r;

    return  Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (onChanged != null && !isLoading) {
              onChanged!(!isOn);
            }
          },
          child: Container(
            width: trackW,
            height: trackH,
            decoration: BoxDecoration(
              color: isOn ? AppColors.primaryColor : AppColors.labelsColor,
              borderRadius: BorderRadius.circular(trackH / 2),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: Container(
                  width: thumbSize,
                  height: thumbSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: isLoading
                      ? Center(
                    child: SizedBox(
                      width: 10.w,
                      height: 10.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: isOn
                            ? AppColors.primaryColor
                            : AppColors.labelsColor,
                      ),
                    ),
                  )
                      : null,
                ),
              ),
            ),
          ),
        ),

        if (hasText) ...[
          Spacer(),
          Text(
            isOn ? "ON" : "OFF",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isOn ? AppColors.orangeColor : AppColors.labelsColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ],
    );
  }
}