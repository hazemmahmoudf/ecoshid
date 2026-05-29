import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';

class CardItem extends StatelessWidget {
 const CardItem({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
   this.isLoading=false,

  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool isLoading;
@override
  Widget build(BuildContext context) {
    final Color bgColor = selected ? AppColors.primaryColor : Colors.white.withAlpha(20);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            vertical: 6.h,
            horizontal: 30.w,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          alignment: Alignment.center,
          child:
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),

      ),
    );
  }

}
