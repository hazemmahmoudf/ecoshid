// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../home/presentation/screens/widgets/switch_toggle.dart';
import '../../model/expand_tile_item.dart';
class ExpandableTileRow extends StatelessWidget {
  final ExpandableTileItem item;

  const ExpandableTileRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          SvgPicture.asset(
            item.iconRight,
             color: item.isLogOut ? Colors.red : Colors.white,
            width: 28,
            height: 28,
          ),
          SizedBox(width: 8.w),
          Text(
            item.label,
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
              color: item.isLogOut ? Colors.red : null,
              fontSize: 18
            ),
          ),
          const Spacer(),
          item.isToggle
              ? ToggleSwitch(
                hasText: false,
                  isOn: item.toggleValue,
                  onChanged: item.onToggle,
                )
              : InkWell(
                  onTap: item.onTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: SvgPicture.asset(
                      item.iconLeft!,
                      color: Colors.white,
                      width: 24,
                      height: 24,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
