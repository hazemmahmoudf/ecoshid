import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
class ValidationItem extends StatelessWidget {
  final bool isValid;
  final bool showError;
  final String title;

  const ValidationItem({
    super.key,
    required this.isValid,
    required this.showError,
    required this.title,
  });

  Color _getColor(BuildContext context) {
    if (isValid) return Colors.green;
    if (showError) return Colors.red;
    return Colors.grey;
  }
  @override
  Widget build(BuildContext context) {
    final color = _getColor(context);
    return  Row(
      children: [
        Container(
          width: 30.w,
          height: 30.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child:  Center(
            child: Icon(
              Icons.check,
              color: color,
              size: 20.sp,
            ),
          ),
        ),
        Gap(4.w),
        Flexible(
          child: AutoSizeText(title,style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color
          ),
          minFontSize: 10,
          maxFontSize: 20,
          overflow: TextOverflow.ellipsis,),
        )
      ],
    );
  }
}
