import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ecoshid/core/constants/app_colors.dart';

class ToggleSwitch extends StatefulWidget {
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
  State<ToggleSwitch> createState() => _ToggleSwitchState();
}

class _ToggleSwitchState extends State<ToggleSwitch>
    with SingleTickerProviderStateMixin {
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.isOn;
  }

  void _toggle() {
    setState(() {
      _isOn = !_isOn;
    });
    widget.onChanged?.call(_isOn);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: _toggle,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,

            width: 60.w,
            height: 28.h,

            padding: const EdgeInsets.all(3),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: _isOn
                  ? AppColors.primaryColor
                  : AppColors.labelsColor.withValues(alpha: 0.3),
            ),

            child: AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,

              alignment:
              _isOn ? Alignment.centerRight : Alignment.centerLeft,

              child: Container(
                width: 22.w,
                height: 22.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        if (widget.hasText) ...[
          SizedBox(width: 8.w),

          Text(
            _isOn ? 'ON' : 'OFF',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: _isOn
                  ? AppColors.primaryColor
                  : AppColors.secondaryTextColor,
              height: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}