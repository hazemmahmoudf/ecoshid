import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PillSelectable extends StatelessWidget {
  const PillSelectable({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,required  this.left,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool left;

  @override
  Widget build(BuildContext context) {
    final Color bgColor = selected ? AppColors.secondaryColor : Colors.white.withAlpha(20);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.only(
          bottomRight: left?const Radius.circular(0):const Radius.circular(20),
          bottomLeft: left?const Radius.circular(20):const Radius.circular(0),
          topLeft: left?const Radius.circular(20):const Radius.circular(0),
          topRight: left?const Radius.circular(0):const Radius.circular(20)
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            vertical: 8.h,   
            // horizontal: 34.w,
          ),
          decoration: BoxDecoration(
            color: bgColor,

            borderRadius: BorderRadius.only(
                bottomRight: left?const Radius.circular(0):const Radius.circular(20),
                bottomLeft: left?const Radius.circular(20):const Radius.circular(0),
                topLeft: left?const Radius.circular(20):const Radius.circular(0),
                topRight: left?const Radius.circular(0):const Radius.circular(20)
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: Theme.of(context).textTheme.headlineMedium
          ),
        ),
      ),
    );
  }
 }
