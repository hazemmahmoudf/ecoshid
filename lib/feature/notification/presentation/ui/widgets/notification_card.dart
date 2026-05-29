import 'package:ecoshid/core/helper/functions/box_decoation.dart';
import 'package:ecoshid/core/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class NotificationCard extends StatelessWidget {
  final String image;
  final String title;
  final String time;
  final String des;
  final Color color;

  const NotificationCard({
    super.key,
    required this.image,
    required this.title,
    required this.time,
    required this.des,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: kBoxDecoration(hasBoxShadow: false),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ICON
          IconWidget(
            icon: image,
            borderRadius: 50.r,
            width: 24.w,
            height: 24.h,
            bgColor: color,
          ),

          SizedBox(width: 12.w),

          // CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // TITLE + TIME
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                          color: AppColors.primaryTextColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      time,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                        fontSize:9.sp,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 6.h),

                Text(
                  des,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall

                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}