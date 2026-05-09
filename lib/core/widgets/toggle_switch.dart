import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ToggleSwitch extends StatelessWidget {
  const ToggleSwitch({
    super.key,
    this.isOn = false,
    this.onChanged,
    this.hasText = true,
  });

  final bool isOn;

  final ValueChanged<bool>? onChanged;

  final bool hasText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [
        GestureDetector(
          onTap: () {
            if (onChanged != null) {
              onChanged!(!isOn);
            }
          },

          child: Container(
            width: 52.w,
            height: 28.h,

            decoration: BoxDecoration(
              color: isOn
                  ? AppColors.primaryColor
                  : AppColors.labelsColor,

              borderRadius:
              BorderRadius.circular(
                14.r,
              ),
            ),

            child: AnimatedAlign(
              duration:
              const Duration(
                milliseconds: 200,
              ),

              alignment: isOn
                  ? Alignment.centerRight
                  : Alignment.centerLeft,

              child: Padding(
                padding:
                EdgeInsets.symmetric(
                  horizontal: 2.w,
                ),

                child: Container(
                  width: 22.w,
                  height: 22.h,

                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(
                      30.r,
                    ),

                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),

        if (hasText)
          Flexible(
            child: Padding(
              padding:
              EdgeInsets.only(
                left: 8.w,
              ),

              child: Text(
                isOn ? "ON" : "OFF",

                maxLines: 1,

                overflow:
                TextOverflow.ellipsis,

                style: TextStyle(
                  color: isOn
                      ? AppColors.orangeColor
                      : AppColors.labelsColor,

                  fontWeight:
                  FontWeight.w800,

                  fontSize: 16.sp,
                ),
              ),
            ),
          ),
      ],
    );
  }
}