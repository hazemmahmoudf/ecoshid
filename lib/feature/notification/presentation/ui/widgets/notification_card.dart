import 'package:ecoshid/core/helper/functions/box_decoation.dart';
import 'package:ecoshid/core/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class NotificationCard extends StatelessWidget {
  final String image;
  final String title;
  final String time;
  final String des;
  final Color color;
  const NotificationCard({super.key, required this.image, required this.title, required this.time, required this.des, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: kBoxDecoration(hasBoxShadow: false),
      child: ListTile(
        leading: IconWidget(icon: image, borderRadius: 50.r, width: 24.w, height: 24.h,bgColor: color,),
        title: Row(
          children: [
            Text(title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 12.sp
            ),),
            const Spacer(),
            Text(time,style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 10.sp
            ),)
          ],
        ),
        subtitle: Text(des,style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 12.sp
        ),),
      )
    );
  }
}
