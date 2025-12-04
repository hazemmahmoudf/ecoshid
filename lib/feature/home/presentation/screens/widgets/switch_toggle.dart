import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ToggleSwitch extends StatefulWidget {
  const ToggleSwitch({
    super.key,
    this.isOn = false,
    this.onChanged,
  });

  final bool isOn;
  final ValueChanged<bool>? onChanged;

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

  void _toggle() {
    setState(() {
      _isOn = !_isOn;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(_isOn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: _toggle,
          child: Container(
            width: 56,
            height: 28,
            decoration: BoxDecoration(
              color: _isOn ? AppColors.primaryColor : AppColors.labelsColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Align(
              alignment: _isOn ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
        Spacer(),
        Text(
          _isOn ? 'ON' : 'OFF',
          style: TextStyle(
            color: _isOn ? AppColors.orangeColor : AppColors.labelsColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
