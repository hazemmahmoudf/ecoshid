// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../model/expand_tile_item.dart';
import 'expand_tile_row.dart';


class ExpandableTile extends StatefulWidget {
  final String label;
  final String iconRight;
  final String iconLeft;
  final bool hasColor;

  final List<ExpandableTileItem> items;

  const ExpandableTile({
    super.key,
    required this.label,
    required this.iconRight,
    required this.iconLeft,
    required this.items,
    this.hasColor = false,
  });

  @override
  State<ExpandableTile> createState() => _ExpandableTileState();
}

class _ExpandableTileState extends State<ExpandableTile> {
  bool isExpanded = false;

  void toggleExpand() {
    setState(() => isExpanded = !isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 50),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.lineColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.labelsColor, width: 1),
      ),
      child: Column(
        children: [_headerTile(), if (isExpanded) ..._buildItems()],
      ),
    );
  }

  Widget _headerTile() {
    return InkWell(
      onTap: toggleExpand,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child: Row(
          children: [
            SvgPicture.asset(
              widget.iconRight,
              color: !widget.hasColor ? Colors.white : null,
              width: 28,
              height: 28,
            ),
            SizedBox(width: 8.w),
            Text(
              widget.label,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                fontSize: 18
              ),
            ),
            const Spacer(),
            AnimatedRotation(
              turns: isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 50),
              child: SvgPicture.asset(
                widget.iconLeft,
                color: Colors.white,
                width: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildItems() {
    return List.generate(widget.items.length, (index) {
      return Column(
        children: [
          if (index == 0) Divider(color: Colors.grey.withOpacity(0.5)),
          ExpandableTileRow(item: widget.items[index]),
          if (index != widget.items.length - 1)
            Divider(color: Colors.grey.withOpacity(0.5)),
        ],
      );
    });
  }
}
