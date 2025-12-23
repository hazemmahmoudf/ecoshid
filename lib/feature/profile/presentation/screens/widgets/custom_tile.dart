import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomTile extends StatelessWidget {
  const CustomTile({
    super.key,
    required this.label,
    required this.iconRight,
    required this.iconLeft,
    this.iconColor =  Colors.white,
  });

  final String label;
  final String iconRight;
  final String iconLeft;
 final Color iconColor;
  @override
  Widget build(BuildContext context) {
    return Container(
       decoration: BoxDecoration(
    color: AppColors.lineColor.withOpacity(0.5),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.lineColor, width: 1),
          ),
          child: Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        SvgPicture.asset(iconRight,color: iconColor,width: 30,height: 30,),
        SizedBox(width: 8.w,),
        Text(label,style: Theme.of(context).textTheme.headlineMedium,),
        Spacer(),
      SvgPicture.asset(iconLeft,color: Colors.white),
      ],
    ),
          ),
    );
  }
}
