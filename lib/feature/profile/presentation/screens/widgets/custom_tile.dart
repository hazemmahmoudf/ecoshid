import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomTile extends StatelessWidget {
  const CustomTile({
    super.key,
    required this.label,
    required this.icon,
    this.iconColor =  Colors.white,
  });

  final String label;
  final String icon;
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
        SvgPicture.asset(icon,color: iconColor,width: 30,height: 30,),
        SizedBox(width: 8.w,),
        Text(label,style: Theme.of(context).textTheme.headlineMedium,),
        Spacer(),
      SvgPicture.asset(AppIcons.arrowDown,color: Colors.white),
    
      ],
    ),
          ),
    );
  }
}
