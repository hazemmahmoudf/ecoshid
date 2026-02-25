import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

class _ToggleSwitchState extends State<ToggleSwitch> {
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.isOn;
  }

  @override
  void didUpdateWidget(ToggleSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOn != widget.isOn) {
      setState(() {
        _isOn = widget.isOn;
      });
    }
  }

  void _toggle() {
    setState(() {
      _isOn = !_isOn;
    });
    if (widget.onChanged != null) widget.onChanged!(_isOn);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: _toggle,
          child: Container(
            width: 52.w,
            height: 28.h,
            decoration: BoxDecoration(
              color: _isOn ? AppColors.primaryColor : AppColors.labelsColor,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Align(
              alignment: _isOn ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 22.w,
                height: 22.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        if (widget.hasText)
          Flexible(
            child: Padding(
              padding: EdgeInsets.only(left: 8.w),
              child: AutoSizeText(
                _isOn ? 'ON' : 'OFF',
                maxLines: 1,
                minFontSize: 10,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _isOn ? AppColors.orangeColor : AppColors.labelsColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    );
  }
}