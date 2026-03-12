import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
class FilterTypeButton extends StatelessWidget {
  const FilterTypeButton({super.key, required this.label, required this.isSelected, required this.onTap, required this.isLeft});
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isLeft;


  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 45.h,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.secondaryColor
                : AppColors.background2Color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.horizontal(
              left: isLeft ? const Radius.circular(25) : Radius.zero,
              right: !isLeft ? const Radius.circular(25) : Radius.zero,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color:AppColors.background2Color,
            ),
          ),
        ),
      ),
    );
  }
}
