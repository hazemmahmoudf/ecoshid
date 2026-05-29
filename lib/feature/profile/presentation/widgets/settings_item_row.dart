import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/widgets/toggle_switch.dart';
import '../../data/model/tile_row_model.dart';

class SettingsItemRow extends StatefulWidget {
  final TileRowModel item;

  const SettingsItemRow({super.key, required this.item});

  @override
  State<SettingsItemRow> createState() => _SettingsItemRowState();
}

class _SettingsItemRowState extends State<SettingsItemRow>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            switch (widget.item.actionType) {
              case TileActionType.navigation:
              case TileActionType.dialog:
                if (widget.item.onTap != null) widget.item.onTap!();
                break;
              case TileActionType.expand:
                setState(() => isExpanded = !isExpanded);
                break;
              case TileActionType.toggle:
                break;
            }
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Row(
              children: [
                SvgPicture.asset(
                  widget.item.iconRight,
                  width: 30.w,
                  height: 30.w,
                  colorFilter:  ColorFilter.mode(
                  widget.item.isLogOut?AppColors.errorColor : AppColors.background2Color,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    widget.item.label,
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      color: widget.item.isLogOut ? AppColors.errorColor : AppColors.background2Color,
                    ),
                  ),
                ),
                if (widget.item.isToggle)
                  ToggleSwitch(
                    hasText: false,

                    // isOn: widget.item.toggleValue,
                    onChanged: widget.item.onToggle,
                  )
                else if (widget.item.actionType == TileActionType.expand ||
                    widget.item.iconLeft != null)
                  AnimatedRotation(
                    turns: isExpanded ? 0.25 : 0, 
                    duration: const Duration(milliseconds: 10), 
                    child: widget.item.iconLeft != null
                        ? SvgPicture.asset(
                            widget.item.iconLeft!,
                            width: 25.w,
                            height: 25.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.background2Color,
                        BlendMode.srcIn,
                      ),
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        ),
        // Expandable content
        if (widget.item.actionType == TileActionType.expand && isExpanded)
          Padding(
            padding: EdgeInsets.only(left: 12.w, top: 0.h, bottom: 8.h),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.item.expandContent ?? [],
              ),
            ),
          ),
      ],
    );
  }
}
